.MODEL SMALL
.STACK 100H
.DATA
    ; DEFINE YOUR VARIABLES
    
    input db "Enter number of user: $"
    input1 db 10,13,"Age: $"
    input2 db 10,13,"Salary: $"
    input3 db 10,13,"Job Designation: $"
    
    output db 10,13,"Calculated taxes: $"
    
    count db 0
    counter dw 0
    print_count db 0
    
    buffer db 8 DUP('$') ; buffer to store input string (6 digits + carriage return)
    
    age dw 0
    salary dw 0 
    
    temp1 db 0
    temp2 dw 0
    
    job db 20 dup("$")
    
    tax_cal dw ?    
    
    tax dw 20 dup("$") 
    
    job_check db "PRESIDENT$"
      
   
.CODE  
    MAIN PROC
        
        MOV AX, @DATA
        MOV DS, AX
        
        ; YOUR CODE STARTS HERE  
        
        mov sp, 100h
        
        mov ah,9     ;input prompt for user count
        lea dx,input
        int 21h       
        
        mov ah,1     ;taking input and storing user count in count var
        int 21h
        sub al,30h 
        mov print_count,al        
        add al,1
        mov count,al
                
        
        mov ah,2     ;new line
        mov dl,0ah
        int 21h
        mov dl,0dh
        int 21h       
        
        mov ch,0      ;loop control with user count
        mov cl,count
        
        loop1:
        
        mov ah,9                  
        lea dx,input1
        int 21h  
           
        mov ah,0ah     ;taking age input as string and storing it in buffer var
        lea dx, buffer
        int 21h
 
        ; Convert input string to integer
        LEA SI, [buffer+2] ; offset to the start of input buffer (skip first byte which contains the length)
        XOR AX, AX             ; clear AX register (will hold the converted number)
        convert_loop1:
            MOV BL, [SI]           ; load next character from buffer
            CMP BL, 0Dh            ; check if it's end of string
            JE convert_done1        ; if it is, conversion is done
            SUB BL, 30H            ; convert ASCII to binary
            MOV CX, 10             ; multiply AX by 10
            MUL CX
            ADD AX, BX             ; add the converted digit to AX
            INC SI                 ; move to next character
            JMP convert_loop1       ; repeat for next character
        convert_done1:
            ; At this point, AX holds the converted number
            MOV [age], AX      ; Store the converted number in the amount variable
    

;---------------------------------------------------------------

                                             
        mov ah,9                  
        lea dx,input2
        int 21h 
        
        
        mov ah,0ah     ;taking age input as string and storing it in buffer var
        lea dx, buffer
        int 21h
 
        ; Convert input string to integer
        LEA SI, [buffer+2] ; offset to the start of input buffer (skip first byte which contains the length)
        XOR AX, AX             ; clear AX register (will hold the converted number)
        convert_loop2:
            MOV BL, [SI]           ; load next character from buffer
            CMP BL, 0Dh            ; check if it's end of string
            JE convert_done2        ; if it is, conversion is done
            SUB BL, 30H            ; convert ASCII to binary
            MOV CX, 10             ; multiply AX by 10
            MUL CX
            ADD AX, BX             ; add the converted digit to AX
            INC SI                 ; move to next character
            JMP convert_loop2       ; repeat for next character
        convert_done2:
            ; At this point, AX holds the converted number
            MOV [salary], AX      ; Store the converted number in the amount variable        
        
                                                             

;--------------------------------------------------------------"                                                      
        
        mov ah,9                  
        lea dx,input3
        int 21h                  
        
        mov ah,0ah     ;taking job designation input and storing it in job array
        lea dx,job
        int 21h   


        ; Compare strings letter by letter
        LEA SI, job + 2   
        LEA DI, job_check      
        MOV CX, 9               
    
        check_job:
            MOV AL,[SI]       
            MOV BL,[DI]           
            CMP AL,BL            
            JNE not_equal         
            INC SI                
            INC DI                    
            LOOP check_job         
        
            ; If strings are equal
            JMP no_tax
    
        not_equal:
            ; If strings are not equal now check age 
            CMP age, 18
            JL no_tax 
            
            CMP salary, 10000
            JL no_tax
            
            cmp salary, 20000
            JG high_tax
            
            ;calculate 5% tax
            mov ax,salary   
            mov bx,5
            
            mul bx
            
            mov cx,100
            
            div cx
            
            mov tax_cal,ax 
            
            jmp bottom
 
            high_tax:
            ;calculate 10% tax
            mov ax,salary   
            mov bx,10
            
            mul bx
            
            mov cx,100
            
            div cx
            
            mov tax_cal,ax 
            
            jmp bottom
        
        
        no_tax:  ; president found no tax
        
        mov tax_cal,0
        
        bottom:
        
        mov ah,2     ;new line
        mov dl,0ah
        int 21h
        mov dl,0dh
        int 21h    
        
;----------------------------;
        
        mov si,counter
        mov ax, tax_cal
        mov tax[si], ax              
        
        dec count
        add counter,2
        mov cx,0
        mov cl,count
        
        loop loop1 
        

;print output;

        
        mov ah,09h
        lea dx,output     
        int 21h
        

        mov cl,print_count
        mov si,0

        print_loop:
        
        mov ah,2     ;new line
        mov dl,0ah
        int 21h
        mov dl,0dh
        int 21h 

        mov ax,tax[si] 
        
        mov temp1,cl 
        mov temp2,si

        ; Convert number to string and print
        MOV BX, 10             
        MOV CX, 0             
        ;MOV SI, 5               
        
        digit_loop:
            XOR DX, DX            
            DIV BX                 
            ADD DL, '0'           
            PUSH DX                  ; Push the digit on the stack
            INC CX                 
            CMP AX, 0            
            JNE digit_loop         
        
        print_digits:
            POP DX                   ; Pop the digit from the stack
            MOV AH, 02H          
            INT 21H               
            LOOP print_digits       
        
        mov si,temp2
        mov cl,temp1
        add si,2                                                                          
                                       
                                       
        loop print_loop                               
                                       
                ; YOUR CODE ENDS HERE
        
        end:
        
        MOV AX, 4C00H
        INT 21H 
        
    MAIN ENDP
    END MAIN                   