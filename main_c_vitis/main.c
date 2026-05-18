#include "xil_io.h"
#include "xparameters.h"
#include "netif/xadapter.h"
#include "platform.h"
#include "platform_config.h"
#include "lwipopts.h"
#include "xil_printf.h"
#include "sleep.h"
#include "lwip/priv/tcp_priv.h"
#include "lwip/init.h"
#include "lwip/inet.h"
#include "xil_cache.h"

#define DRAM_BASE_ADDR0 0x90000000
#define DRAM_BASE_ADDR1 0x90013F40
#define START_AXI_ADDR 0xA0000000
#define DONE_AXI_ADDR 0x90F00000
#define TIME_AXI_ADDR 0xB0000000

extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;

struct netif server_netif;
static struct tcp_pcb *pcb = NULL;

void assign_default_ip(ip_addr_t *ip, ip_addr_t *netmask, ip_addr_t *gw) {
    IP4_ADDR(ip, 192, 168, 1, 10);
    IP4_ADDR(netmask, 255, 255, 255, 0);
    IP4_ADDR(gw, 192, 168, 1, 1);
}

void print_ip_settings(ip_addr_t *ip, ip_addr_t *netmask, ip_addr_t *gw) {
    xil_printf("IP Address: %s\r\n", ipaddr_ntoa(ip));
    xil_printf("Netmask: %s\r\n", ipaddr_ntoa(netmask));
    xil_printf("Gateway: %s\r\n", ipaddr_ntoa(gw));
}


static size_t write_offset = 0;  // 주소 누적을 위한 정적 변수
static int validation_cnt = 0;
static u8 validation_label = 0;
static u32 correct = 0;
typedef enum {
    STATE_WAIT_TAG,
    STATE_RECEIVE_WEIGHT,
    STATE_RECEIVE_IMAGE,
	STATE_RECEIVE_START,
	STATE_RECEIVE_VALIDATION
} TransferState;

static TransferState current_state = STATE_WAIT_TAG;

static err_t data_recv_callback(void *arg, struct tcp_pcb *tpcb, struct pbuf *p, err_t err) {
   if (p != NULL) {
	   size_t word_len = p->len;
	   uint8_t *payload = (uint8_t *)p->payload;
	   if (current_state == STATE_WAIT_TAG) {
		   // 처음 패킷에서 태그 처리 ("WEIGHT" 또는 "IMAGE")
		   if (p->len >= 5) {
			   if (memcmp(payload, "WEIGHT", 6) == 0) {
				   Xil_Out32(TIME_AXI_ADDR, 0xFFFFFFFF);
//				   xil_printf(">> Identified: WEIGHT\r\n");
				   current_state = STATE_RECEIVE_WEIGHT;
			   } else if (memcmp(payload, "IMAGE", 5) == 0) {
				   Xil_Out32(TIME_AXI_ADDR, 0xFFFFFFFF);
//				   xil_printf(">> Identified: IMAGE\r\n");
				   current_state = STATE_RECEIVE_IMAGE;
			   }else if (memcmp(payload, "START", 5) == 0) {
				   Xil_Out32(TIME_AXI_ADDR, 0xFFFFFFFF);
//				   xil_printf(">> Identified: START\r\n");
				   current_state = STATE_RECEIVE_START;
			   }else if (memcmp(payload, "VALIDATION", 10) == 0) {
				   Xil_Out32(TIME_AXI_ADDR, 0xFFFFFFFF);
//				   xil_printf(">> Identified: VALIDATION\r\n");
				   current_state = STATE_RECEIVE_VALIDATION;
			   } else {
				   xil_printf(">> Unknown header received.\r\n");
				   tcp_close(tpcb);
				   pbuf_free(p);
				   return ERR_OK;
			   }
		   }
		   else {
			   xil_printf(">> Invalid tag length.\r\n");
			   tcp_close(tpcb);
			   pbuf_free(p);
			   return ERR_OK;
		   }

		   tcp_recved(tpcb, p->len);
		   pbuf_free(p);
		   return ERR_OK;
	   }
	   if(current_state == STATE_RECEIVE_WEIGHT || current_state == STATE_RECEIVE_IMAGE || current_state == STATE_RECEIVE_VALIDATION){
		   // 이후 데이터 처리
		   uint32_t base_addr = (current_state == STATE_RECEIVE_WEIGHT) ? DRAM_BASE_ADDR0 : DRAM_BASE_ADDR1;
		   if(current_state == STATE_RECEIVE_VALIDATION && write_offset == 0){
			   u8 received_value = payload[0];
			   if(received_value <= 9){
				   validation_label = received_value;
//				   xil_printf(">> %d\r\n\r\n", validation_label);
			   }
			   else{
				   validation_label = 10;
//				   xil_printf(">> %d\r\n\r\n", validation_label);
			   }
			   for (size_t i = 0; i < word_len-1; i++) {
			   			   Xil_Out8(base_addr + write_offset + i, payload[i+1]);
			   		   }
			   write_offset += word_len-1;
		   }
		   else {
			   for (size_t i = 0; i < word_len; i++) {
				   Xil_Out8(base_addr + write_offset + i, payload[i]);
			   }
			   write_offset += word_len;
		   }


//		   xil_printf(">> %d\r\n", write_offset);

		   if(current_state == STATE_RECEIVE_VALIDATION && write_offset == 3136){
		   		   Xil_Out32(START_AXI_ADDR, 0xFFFFFFFF);
//		   		   xil_printf(">> MNIST START.\r\n");
		   		   for(volatile int i=0; i<8000; i++);		// 딜레이
		   		   write_offset = 0;
		   		   u8 Predicted_number = 0;
		   		   while(1){
		   					if (Xil_In32(START_AXI_ADDR) == 0xFFFFFFFF) {
		   							if (validation_cnt == 9999){
//		   								xil_printf(">> Predicted number : %d\r\n", Xil_In32(START_AXI_ADDR));
		   								Predicted_number = Xil_In32(START_AXI_ADDR);
		   								Xil_In32(START_AXI_ADDR);

		   								u32 cycles = Xil_In32(TIME_AXI_ADDR);
		   								u32 sec_int = cycles / 50000000;                          // 정수부(초)
		   								u32 sec_frac = ((cycles % 50000000) * 1000) / 50000000;   // 소수점 이하 3자리
		   								xil_printf(">> %d / 10000\r\n\r\n", validation_cnt+1);
		   								xil_printf(">> Total cycles : %u\r\n", cycles);
		   								xil_printf(">> Total time : %u.%03u sec\r\n\r\n", sec_int, sec_frac);

		   								if(validation_label==Predicted_number)
											correct++;
//		   								else
//		   									xil_printf(">> %u  ,  %u , %d\r\n\r\n", validation_label, Predicted_number, validation_cnt+1);

		   								u32 accuracy_int = correct / 100;
		   								u32 accuracy_frac = (correct % 100);
		   								xil_printf(">> Accuracy : %u.%02u%%\r\n\r\n", accuracy_int, accuracy_frac);
		   								tcp_write(tpcb, "ACK", 3, 1);    // 2. 'ACK' 메시지를 클라이언트로 전송
										tcp_output(tpcb);                // 3. 즉시 네트워크로 내보냄(버퍼에 쌓지 않고)
		   								current_state = STATE_WAIT_TAG;
		   								validation_cnt = 0;
		   								break;
		   							}
		   							else{
		   								if((validation_cnt + 1)%1000==0){
//		   									xil_printf(">> Predicted number : %d\r\n", Xil_In32(START_AXI_ADDR));
//		   									u32 cycles = Xil_In32(START_AXI_ADDR);
//											u32 ms_int = cycles / 50000;                        // 정수부(ms)
//											u32 ms_frac = ((cycles % 50000) * 1000) / 50000;    // 소수점 이하 3자리
//											xil_printf(">> Total cycles : %u\r\n", cycles);
//											xil_printf(">> Elapsed time : %u.%03u ms\r\n", ms_int, ms_frac);
		   									xil_printf(">> %d / 10000\r\n\r\n", validation_cnt+1);
		   								}

										Predicted_number = Xil_In32(START_AXI_ADDR);
										Xil_In32(START_AXI_ADDR);

//		   								xil_printf(">> %u  ,  %u \r\n\r\n", validation_label, Predicted_number);

		   								if(validation_label==Predicted_number)
		   									correct++;
//		   								else
//		   									xil_printf(">> %u  ,  %u , %d\r\n\r\n", validation_label, Predicted_number, validation_cnt+1);

		   								tcp_write(tpcb, "ACK", 3, 1);    // 2. 'ACK' 메시지를 클라이언트로 전송
										tcp_output(tpcb);                // 3. 즉시 네트워크로 내보냄(버퍼에 쌓지 않고)

		   								current_state = STATE_RECEIVE_VALIDATION;
		   								validation_cnt++;
		   								break;
		   							}
		   						}
		   				}
		   	   }
		   	   tcp_recved(tpcb, p->len);
		   	   pbuf_free(p);
		   	   return ERR_OK;

		      }
	   }

   else {
           // 데이터 전송 완료 후 처리
           if (current_state == STATE_RECEIVE_WEIGHT) {
        	   u32 cycles = Xil_In32(TIME_AXI_ADDR);
        	   u32 ms_int = cycles / 50000;                        // 정수부(ms)
        	   u32 ms_frac = ((cycles % 50000) * 1000) / 50000;    // 소수점 이하 3자리

               xil_printf(">> Weight transmission complete.\r\n");
               xil_printf(">> Total cycles : %u\r\n", cycles);
			   xil_printf(">> Total time : %u.%03u ms\r\n", ms_int, ms_frac);
			   xil_printf(">> Accumulated transferred bytes : %u byte\r\n\r\n", write_offset);
               current_state = STATE_WAIT_TAG;
           } else if (current_state == STATE_RECEIVE_IMAGE) {
        	   u32 cycles = Xil_In32(TIME_AXI_ADDR);
        	   u32 ms_int = cycles / 50000;                        // 정수부(ms)
        	   u32 ms_frac = ((cycles % 50000) * 1000) / 50000;    // 소수점 이하 3자리

			   xil_printf(">> Image transmission complete.\r\n");
			   xil_printf(">> Total cycles : %u\r\n", cycles);
			   xil_printf(">> Total time : %u.%03u ms\r\n", ms_int, ms_frac);
			   xil_printf(">> Accumulated transferred bytes : %u byte\r\n\r\n", write_offset);
               current_state = STATE_WAIT_TAG;
           } else if (current_state == STATE_RECEIVE_START) {
//               xil_printf(">> MNIST START.\r\n");
               Xil_Out32(START_AXI_ADDR, 0xFFFFFFFF);
               for(volatile int i=0; i<8000; i++);   	// 딜레이
               current_state = current_state;
           }
           else {
        	   correct = 0;
        	   xil_printf(">> VALIDATION FINISH.\r\n\r\n");
			   current_state = current_state;
           }
           write_offset = 0;
             // 다음 세션 준비
           tcp_close(tpcb);
           start_application1();  // 다시 대기
       }

       return ERR_OK;
   }




static err_t accept_callback(void *arg, struct tcp_pcb *newpcb, err_t err) {
    xil_printf("Connection accepted from %s:%d\r\n", ipaddr_ntoa(&newpcb->remote_ip), newpcb->remote_port);
    tcp_recv(newpcb, data_recv_callback);
    return ERR_OK;
}

void start_application1(void) {
    struct tcp_pcb *pcb;
    err_t err;

    pcb = tcp_new();
    if (pcb == NULL) {
        xil_printf("Error creating TCP PCB\n");
        return;
    }

    err = tcp_bind(pcb, IP_ADDR_ANY, 1000);
    if (err != ERR_OK) {
//        xil_printf("Error binding to port 1234\n");
    	if(current_state == STATE_RECEIVE_START){
			while(1){
					if (Xil_In32(START_AXI_ADDR) == 0xFFFFFFFF) {
							u32 cycles0 = Xil_In32(TIME_AXI_ADDR);
							u32 ms_int0 = cycles0 / 50000;                        // 정수부(ms)
							u32 ms_frac0 = ((cycles0 % 50000) * 1000) / 50000;    // 소수점 이하 3자리

							xil_printf(">> Inference complete.\r\n");
							xil_printf(">> Predicted number : %d\r\n", Xil_In32(START_AXI_ADDR));
							u32 cycles = Xil_In32(START_AXI_ADDR);
							u32 ms_int = cycles / 50000;                        // 정수부(ms)
							u32 ms_frac = ((cycles % 50000) * 1000) / 50000;    // 소수점 이하 3자리
							xil_printf(">> FPGA cycles : %u\r\n", cycles);
							xil_printf(">> FPGA time : %u.%03u ms\r\n\r\n", ms_int, ms_frac);

							xil_printf(">> Total cycles : %u\r\n", cycles0);
							xil_printf(">> Total time : %u.%03u ms\r\n\r\n", ms_int0, ms_frac0);

							current_state = STATE_WAIT_TAG;
							break;
						}
				}
    	}
        return;
    }

    pcb = tcp_listen(pcb);
    if (pcb == NULL) {
        xil_printf("Error listening on port 1234\n");
        return;
    }

    xil_printf("Waiting for client connections...\n");
    tcp_accept(pcb, accept_callback);
}


int main(void) {
    struct netif *netif;
    unsigned char mac_ethernet_address[] = { 0x00, 0x0a, 0x35, 0x00, 0x01, 0x02 };

    Xil_DCacheDisable();
    netif = &server_netif;
    init_platform();
    xil_printf("\r\n\r\n");
    xil_printf("-----lwIP RAW Mode TCP Server Application-----\r\n");

    lwip_init();

    if (!xemac_add(netif, NULL, NULL, NULL, mac_ethernet_address, PLATFORM_EMAC_BASEADDR)) {
        xil_printf("Error adding N/W interface\r\n");
        return -1;
    }

    netif_set_default(netif);

    platform_enable_interrupts();

    netif_set_up(netif);

    assign_default_ip(&(netif->ip_addr), &(netif->netmask), &(netif->gw));
    print_ip_settings(&(netif->ip_addr), &(netif->netmask), &(netif->gw));

    xil_printf("\r\n");

    print_app_header();

    start_application1();

    xil_printf("\r\n");

    while (1) {
        if (TcpFastTmrFlag) {
            tcp_fasttmr();
            TcpFastTmrFlag = 0;
            }
        if (TcpSlowTmrFlag) {
            tcp_slowtmr();
            TcpSlowTmrFlag = 0;
        }

        xemacif_input(netif);

    }


    cleanup_platform();
    return 0;
}



