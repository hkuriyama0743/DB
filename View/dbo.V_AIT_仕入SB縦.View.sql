USE [testfg]
GO

/****** Object:  View [dbo].[V_AIT_仕入SB縦]    Script Date: 2025/05/09 19:06:25 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





CREATE VIEW [dbo].[V_AIT_仕入SB縦] AS
  SELECT 
         "管理NO"
        ,"担当者"
        ,"処理区分"
        ,"成約NO"
        ,"成約NO行"
        ,"請求先CD"
        ,"成約先状況1"
        ,"成約先状況2"
        ,"成約先状況3"
        ,"成約先状況4"
        ,"成約先状況5"
        ,"成約先状況6"
        ,"作業形態CD"
        ,"契約期間開始日"
        ,"契約期間終了日"
        ,"原価項目通貨CD"
        ,"原価項目単位CD"
        ,"原価項目単価"
        ,"備考"
        ,"発地CD"
        ,"船社CD"
        ,"ルートCD"
        ,"着地CD"
        ,"CHARGECD"
        ,"CHARGE通貨単位CD"
        ,"CHARGE単位CD"
        ,"CHARGE単価"
        ,"SORT_NO"
    FROM (
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2030'          AS "CHARGECD"
                ,"DOCFEE通貨CD"  AS "CHARGE通貨単位CD"
                ,"DOCFEE原価CD"  AS "CHARGE単位CD"
                ,"DOCFEE単価"    AS "CHARGE単価"
                , 1              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2031'
                ,"DOCFEE※通貨CD"
                ,"DOCFEE※原価CD"
                ,"DOCFEE※単価"
                , 2              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2010'
                ,"THC通貨CD"
                ,"THC原価CD"
                ,"THC単価"
                , 3              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2220'
                ,"LSS通貨CD"
                ,"LSS原価CD"
                ,"LSS単価"
                , 4              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2050'
                ,"FAF通貨CD"
                ,"FAF原価CD"
                ,"FAF単価"
                , 5              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2060'
                ,"YAS通貨CD"
                ,"YAS原価CD"
                ,"YAS単価"
                , 6              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2070'
                ,"EBS通貨CD"
                ,"EBS原価CD"
                ,"EBS単価"
                , 7              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2160'
                ,"CIC通貨CD"
                ,"CIC原価CD"
                ,"CIC単価"
                , 8              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2210'
                ,"EMC通貨CD"
                ,"EMC原価CD"
                ,"EMC単価"
                , 9              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2240'
                ,"PCS通貨CD"
                ,"PCS原価CD"
                ,"PCS単価"
                , 10              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'3190'
                ,"OBS通貨CD"
                ,"OBS原価CD"
                ,"OBS単価"
                , 11              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2637'
                ,"PSF通貨CD"
                ,"PSF原価CD"
                ,"PSF単価"
                , 12              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2250'
                ,"PSS通貨CD"
                ,"PSS原価CD"
                ,"PSS単価"
                , 13              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2780'
                ,"SEALFEE通貨CD"
                ,"SEALFEE原価CD"
                ,"SEALFEE単価"
                , 14              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2750'
                ,"CML通貨CD"
                ,"CML原価CD"
                ,"CML単価"
                , 15              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2636'
                ,"AMS通貨CD"
                ,"AMS原価CD"
                ,"AMS単価"
                , 16              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'3590'
                ,"EFF通貨CD"
                ,"EFF原価CD"
                ,"EFF単価"
                , 17              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2100'
                ,"CAF通貨CD"
                ,"CAF原価CD"
                ,"CAF単価"
                , 18              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2190'
                ,"CRC通貨CD"
                ,"CRC原価CD"
                ,"CRC単価"
                , 19              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2830'
                ,"T_S通貨CD"
                ,"T_S原価CD"
                ,"T_S単価"
                , 20              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'3090'
                ,"ADDITIONAL通貨CD"
                ,"ADDITIONAL原価CD"
                ,"ADDITIONAL単価"
                , 21              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2120'
                ,"HDS通貨CD"
                ,"HDS原価CD"
                ,"HDS単価"
                , 22              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'4100'
                ,"D_O交換費用※通貨CD"
                ,"D_O交換費用※原価CD"
                ,"D_O交換費用※単価"
                , 23              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2041'
                ,"D_OFEE※通貨CD"
                ,"D_OFEE※原価CD"
                ,"D_OFEE※単価"
                , 24              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2020'
                ,"CFSCHG通貨CD"
                ,"CFSCHG原価CD"
                ,"CFSCHG単価"
                , 25              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2490'
                ,"DRS通貨CD"
                ,"DRS原価CD"
                ,"DRS単価"
                , 26              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2130'
                ,"HDC通貨CD"
                ,"HDC原価CD"
                ,"HDC単価"
                , 27              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2111'
                ,"搬出料通貨CD"
                ,"搬出料原価CD"
                ,"搬出料単価"
                , 28              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2211'
                ,"EMC※通貨CD"
                ,"EMC※原価CD"
                ,"EMC※単価"
                , 29              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2080'
                ,"FAF_YAS_EBS通貨CD"
                ,"FAF_YAS_EBS原価CD"
                ,"FAF_YAS_EBS単価"
                , 30              AS "SORT_NO" 
             FROM T_仕入SB連携情報
            UNION ALL
           SELECT 
                 管理NO
                ,担当者
                ,処理区分
                ,成約NO
                ,成約NO行
                ,請求先CD
                ,成約先状況1
                ,成約先状況2
                ,成約先状況3
                ,成約先状況4
                ,成約先状況5
                ,成約先状況6
                ,作業形態CD
                ,契約期間開始日
                ,契約期間終了日
                ,原価項目通貨CD
                ,原価項目単位CD
                ,原価項目単価
                ,備考
                ,発地CD
                ,船社CD
                ,ルートCD
                ,着地CD
                ,'2930'
                ,"SPCG通貨CD"
                ,"SPCG原価CD"
                ,"SPCG単価"
                , 30              AS "SORT_NO" 
             FROM T_仕入SB連携情報
         ) T_仕入SB縦
GO

