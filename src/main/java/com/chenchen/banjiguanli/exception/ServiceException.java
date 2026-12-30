package com.chenchen.banjiguanli.exception;

/**
 * Service 层统一运行时异常：把 SQLException 等技术异常转换为业务异常。
 * message 只包含可展示给调用方的通用信息，底层原因保留在 cause 与服务端日志中。
 */
public class ServiceException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public ServiceException(String message) {
        super(message);
    }

    public ServiceException(String message, Throwable cause) {
        super(message, cause);
    }
}
