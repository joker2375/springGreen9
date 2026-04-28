package com.spring.springGreen9.service;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional; 
import org.springframework.web.multipart.MultipartFile;

import com.spring.springGreen9.dao.ShopDAO;
import com.spring.springGreen9.vo.GiftVO;

@Service 
public class ShopServiceImpl implements ShopService {

    @Autowired
    ShopDAO shopDAO; 

    @Override
    public int setGiftInput(MultipartFile fName, GiftVO vo, String uploadPath) {
        int res = 0;
        try {
            if(!uploadPath.endsWith(File.separator)) uploadPath += File.separator;
            File folder = new File(uploadPath);
            if(!folder.exists()) folder.mkdirs(); 

            if(fName != null && !fName.isEmpty()) {
                String oFileName = fName.getOriginalFilename();
                UUID uuid = UUID.randomUUID();
                String sFileName = uuid.toString() + "_" + oFileName;
                
                byte[] data = fName.getBytes();
                FileOutputStream fos = new FileOutputStream(uploadPath + sFileName);
                fos.write(data);
                fos.close();
                vo.setProductImage(sFileName);
            } 
            res = shopDAO.setGiftInput(vo);
        } catch (IOException e) {
            e.printStackTrace();
        }
        return res; 
    }

    @Override
    public List<GiftVO> getGiftList() {
        return shopDAO.getGiftList(); 
    }

    // 🚀 [에러 해결!] 외래키 제약 때문에 구매 내역을 먼저 지워야 함! 🌌
    @Override
    @Transactional // 🦾 두 삭제 작업이 한 몸처럼 움직여야 해서 필수야!
    public void setGiftDelete(int idx) {
        // 1. gift_log 테이블에서 이 상품(idx)과 연결된 데이터를 먼저 싹 지워! 🦾
        shopDAO.deleteGiftLogWithProduct(idx);
        
        // 2. 이제 연결된 자식이 없으니 안심하고 상품을 지워! 🌌
        shopDAO.setGiftDelete(idx);
    }

    @Override
    public List<GiftVO> getMyGiftBox(String mid) {
        return shopDAO.getMyGiftBox(mid);
    }

    @Override
    @Transactional 
    public int setGiftBuy(String mid, int giftIdx, int price) {
        int res = 0;
        try {
            int pointRes = shopDAO.updateUserPoint(mid, price);
            if(pointRes != 0) {
                res = shopDAO.setGiftBuyStore(mid, giftIdx);
            }
        } catch (Exception e) {
            e.printStackTrace();
            res = 0; 
        }
        return res; 
    }

    @Override
    @Transactional 
    public int setGiftRefund(String mid, int logIdx, int price) {
        int res = 0;
        try {
            int pointRes = shopDAO.updateUserPointRefund(mid, price);
            if(pointRes != 0) {
                res = shopDAO.setGiftRefundDelete(logIdx);
            }
        } catch (Exception e) {
            e.printStackTrace();
            res = 0;
        }
        return res; 
    }
}