package com.example.service;

import com.example.domain.Account;

import java.util.List;


public interface AccountService {

    public List<Account> findAll();

    public void saveAccount(String content,String author);
}
