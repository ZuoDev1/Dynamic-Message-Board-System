package com.example.test;

import com.example.utils.DateConvertUtils;
import org.junit.Test;

import java.text.ParseException;
import java.util.Date;

public class DateUtils {

    @Test
    public void testconvert() throws ParseException {
        String s = "2025-07-16 21:32:00";
        Date date = new Date();
        System.out.println(date);
        String niceTime = DateConvertUtils.getNiceTime(s);
        System.out.println(niceTime);
    }
}
