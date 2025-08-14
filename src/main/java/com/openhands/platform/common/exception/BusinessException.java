package com.openhands.platform.common.exception;

/**
 * 业务异常
 * 
 * @author OpenHands
 * @since 1.0.0
 */
public class BusinessException extends RuntimeException {
    
    private static final long serialVersionUID = 1L;
    
    public BusinessException(String message) {
        super(message);
    }
    
    public BusinessException(String message, Throwable cause) {
        super(message, cause);
    }
}