package com.example.service.impl;

import com.example.dao.MessageDao;
import com.example.domain.Message;
import com.example.service.MessageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class MessageServiceImpl implements MessageService {

    @Autowired
    MessageDao messageDao;

    @Override
    public List<Message> findAll() {
        return messageDao.findAll();
    }

    @Override
    public List<Message> findAllVisiable() {
        return messageDao.findAllVisiable();
    }

    @Override
    public void insertMessage(Message message) {
        messageDao.InsertMessage(message);
    }

    @Override
    public void setHiddenById(Integer id) {
        messageDao.setHiddenById(id);
    }

    @Override
    public void addLikes(Integer id) {
        messageDao.addLikesById(id);
    }

    @Override
    public void miuisLikes(Integer id) {
        messageDao.minusLikesById(id);
    }

    @Override
    public Message getMessageById(Integer id) {
        return messageDao.findMessageById(id);
    }

    @Override
    public void updateMessage(Message message) {
        try {
            messageDao.updateMessage(message);
        } catch (Exception e) {
            // 打印异常日志
            e.printStackTrace();

            throw new RuntimeException("更新消息失败", e);  // 触发事务回滚
        }
    }
}
