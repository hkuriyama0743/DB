USE [testfg]
GO
/****** Object:  View [dbo].[V_AIT_WKWK_見積明細情報縦]    Script Date: 2024/11/14 16:51:10 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[V_AIT_WKWK_見積明細情報縦] AS
 SELECT 
        "WKWK_管理NO"
       ,"WK_管理NO"
       ,"使用ユーザ"
       ,"仕入売価"
       ,"管理NO"
       ,"担当者CD"
       ,"処理区分"
       ,"成約NO"
       ,"成約NO枝番"
       ,"成約NO行番"
       ,"貨物区分"
       ,"契約顧客区分"
       ,"請求先CD"
       ,"成約先状況1"
       ,"成約先状況2"
       ,"成約先状況3"
       ,"成約先状況4"
       ,"成約先状況5"
       ,"成約先状況6"
       ,"作業形態CD"
       ,"荷主CD"
       ,"契約期間開始日"
       ,"契約期間終了日"
       ,"発地CD"
       ,"船社CD"
       ,"ルートCD"
       ,"着地CD"
       ,"Freight区分"
       ,"請求項目CD"
       ,"請求項目通貨CD"
       ,"請求項目単位CD"
       ,"請求項目単価"
       ,"備考"
       ,"運送形態CD"
       ,"発地2CD"
       ,"発地2住所"
       ,"着地2CD"
       ,"着地2住所"
       ,"CHARGECD"
       ,"CHARGE通貨単位CD"
       ,"CHARGE単位CD"
       ,"CHARGE単価"
       ,"TTS通貨CD"
       ,"TTS単価"
       ,"BASEFREIGHT通貨CD"
       ,"BASEFREIGHT単価"
       ,"GRI通貨CD"
       ,"GRI単価"
       ,"FREETIME"
       ,"FREETIME備考"
       ,"合計概算"
       ,"粗利"
       ,"粗利率"
       ,"サーチャージ改定日"
       ,"D_O_CHARGECD"
       ,"D_O_CHARGE通貨単位CD"
       ,"D_O_CHARGE単位CD"
       ,"D_O_CHARGE単価"
       ,"連携状態FLG"
       ,"並び順_契約期間開始日"
       ,"並び順_契約期間終了日"
       ,"並び順_発地CD"
       ,"並び順_船社CD"
       ,"並び順_ルートCD"
       ,"並び順_着地CD"
       ,"並び順_FREETIME"
       ,"並び順_請求項目単位CD"
       ,"FAKフラグ"
       ,"仕入請求先CD"
       ,SORT_KEY
  FROM (
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD1      AS "CHARGECD"
        ,CHARGE通貨単位CD1      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD1      AS "CHARGE単位CD"
        ,CHARGE単価1      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,1      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD2      AS "CHARGECD"
        ,CHARGE通貨単位CD2      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD2      AS "CHARGE単位CD"
        ,CHARGE単価2      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,2      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD3      AS "CHARGECD"
        ,CHARGE通貨単位CD3      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD3      AS "CHARGE単位CD"
        ,CHARGE単価3      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,3      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD4      AS "CHARGECD"
        ,CHARGE通貨単位CD4      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD4      AS "CHARGE単位CD"
        ,CHARGE単価4      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,4      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD5      AS "CHARGECD"
        ,CHARGE通貨単位CD5      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD5      AS "CHARGE単位CD"
        ,CHARGE単価5      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,5      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD6      AS "CHARGECD"
        ,CHARGE通貨単位CD6      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD6      AS "CHARGE単位CD"
        ,CHARGE単価6      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,6      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD7      AS "CHARGECD"
        ,CHARGE通貨単位CD7      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD7      AS "CHARGE単位CD"
        ,CHARGE単価7      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,7      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD8      AS "CHARGECD"
        ,CHARGE通貨単位CD8      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD8      AS "CHARGE単位CD"
        ,CHARGE単価8      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,8      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD9      AS "CHARGECD"
        ,CHARGE通貨単位CD9      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD9      AS "CHARGE単位CD"
        ,CHARGE単価9      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,9      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD10      AS "CHARGECD"
        ,CHARGE通貨単位CD10      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD10      AS "CHARGE単位CD"
        ,CHARGE単価10      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,10      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD11      AS "CHARGECD"
        ,CHARGE通貨単位CD11      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD11      AS "CHARGE単位CD"
        ,CHARGE単価11      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,11      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD12      AS "CHARGECD"
        ,CHARGE通貨単位CD12      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD12      AS "CHARGE単位CD"
        ,CHARGE単価12      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,12      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD13      AS "CHARGECD"
        ,CHARGE通貨単位CD13      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD13      AS "CHARGE単位CD"
        ,CHARGE単価13      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,13      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD14      AS "CHARGECD"
        ,CHARGE通貨単位CD14      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD14      AS "CHARGE単位CD"
        ,CHARGE単価14      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,14      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD15      AS "CHARGECD"
        ,CHARGE通貨単位CD15      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD15      AS "CHARGE単位CD"
        ,CHARGE単価15      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,15      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD16      AS "CHARGECD"
        ,CHARGE通貨単位CD16      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD16      AS "CHARGE単位CD"
        ,CHARGE単価16      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,16      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD17      AS "CHARGECD"
        ,CHARGE通貨単位CD17      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD17      AS "CHARGE単位CD"
        ,CHARGE単価17      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,17      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD18      AS "CHARGECD"
        ,CHARGE通貨単位CD18      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD18      AS "CHARGE単位CD"
        ,CHARGE単価18      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,18      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD19      AS "CHARGECD"
        ,CHARGE通貨単位CD19      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD19      AS "CHARGE単位CD"
        ,CHARGE単価19      AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,19      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

UNION ALL
  SELECT T_WKWK_MITU_DETAIL.WKWK_管理NO
        ,T_WKWK_MITU_DETAIL.WK_管理NO
        ,T_WKWK_MITU_DETAIL.使用ユーザ
        ,T_WKWK_MITU_DETAIL.仕入売価
        ,T_WKWK_MITU_DETAIL.管理NO
        ,T_WKWK_MITU_DETAIL.担当者CD
        ,T_WKWK_MITU_DETAIL.処理区分
        ,T_WKWK_MITU_DETAIL.成約NO
        ,T_WKWK_MITU_DETAIL.成約NO枝番
        ,T_WKWK_MITU_DETAIL.成約NO行番
        ,T_WKWK_MITU_DETAIL.貨物区分
        ,T_WKWK_MITU_DETAIL.契約顧客区分
        ,T_WKWK_MITU_DETAIL.請求先CD
        ,T_WKWK_MITU_DETAIL.成約先状況1
        ,T_WKWK_MITU_DETAIL.成約先状況2
        ,T_WKWK_MITU_DETAIL.成約先状況3
        ,T_WKWK_MITU_DETAIL.成約先状況4
        ,T_WKWK_MITU_DETAIL.成約先状況5
        ,T_WKWK_MITU_DETAIL.成約先状況6
        ,T_WKWK_MITU_DETAIL.作業形態CD
        ,T_WKWK_MITU_DETAIL.荷主CD
        ,T_WKWK_MITU_DETAIL.契約期間開始日
        ,T_WKWK_MITU_DETAIL.契約期間終了日
        ,T_WKWK_MITU_DETAIL.発地CD
        ,T_WKWK_MITU_DETAIL.船社CD
        ,T_WKWK_MITU_DETAIL.ルートCD
        ,T_WKWK_MITU_DETAIL.着地CD
        ,T_WKWK_MITU_DETAIL.Freight区分
        ,T_WKWK_MITU_DETAIL.請求項目CD
        ,T_WKWK_MITU_DETAIL.請求項目通貨CD
        ,T_WKWK_MITU_DETAIL.請求項目単位CD
        ,T_WKWK_MITU_DETAIL.請求項目単価
        ,T_WKWK_MITU_DETAIL.備考
        ,T_WKWK_MITU_DETAIL.運送形態CD
        ,T_WKWK_MITU_DETAIL.発地2CD
        ,T_WKWK_MITU_DETAIL.発地2住所
        ,T_WKWK_MITU_DETAIL.着地2CD
        ,T_WKWK_MITU_DETAIL.着地2住所
        ,CHARGECD20              AS "CHARGECD"
        ,CHARGE通貨単位CD20      AS "CHARGE通貨単位CD"
        ,CHARGE単位CD20          AS "CHARGE単位CD"
        ,CHARGE単価20            AS "CHARGE単価"
        ,T_WKWK_MITU_DETAIL.TTS通貨CD
        ,T_WKWK_MITU_DETAIL.TTS単価
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT通貨CD
        ,T_WKWK_MITU_DETAIL.BASEFREIGHT単価
        ,T_WKWK_MITU_DETAIL.GRI通貨CD
        ,T_WKWK_MITU_DETAIL.GRI単価
        ,T_WKWK_MITU_DETAIL.FREETIME
        ,T_WKWK_MITU_DETAIL.FREETIME備考
        ,T_WKWK_MITU_DETAIL.合計概算
        ,T_WKWK_MITU_DETAIL.粗利
        ,T_WKWK_MITU_DETAIL.粗利率
        ,T_WKWK_MITU_DETAIL.サーチャージ改定日
        ,T_WKWK_MITU_DETAIL.D_O_CHARGECD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE通貨単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単位CD
        ,T_WKWK_MITU_DETAIL.D_O_CHARGE単価
        ,T_WKWK_MITU_DETAIL.連携状態FLG
        ,T_WKWK_MITU_DETAIL.並び順_契約期間開始日
        ,T_WKWK_MITU_DETAIL.並び順_契約期間終了日
        ,T_WKWK_MITU_DETAIL.並び順_発地CD
        ,T_WKWK_MITU_DETAIL.並び順_船社CD
        ,T_WKWK_MITU_DETAIL.並び順_ルートCD
        ,T_WKWK_MITU_DETAIL.並び順_着地CD
        ,T_WKWK_MITU_DETAIL.並び順_FREETIME
        ,T_WKWK_MITU_DETAIL.並び順_請求項目単位CD
        ,T_WKWK_MITU_DETAIL.FAKフラグ
        ,T_WKWK_MITU_DETAIL.仕入請求先CD
        ,20                      AS "SORT_KEY"
    FROM WKWK_見積明細情報 T_WKWK_MITU_DETAIL        
   -- WHERE 仕入売価 = '売価タリフ'

   ) T_WKWK_MITU_DETAIL
WHERE T_WKWK_MITU_DETAIL.CHARGECD IS NOT NULL
GO
