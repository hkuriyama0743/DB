USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI]    Script Date: 2026/01/15 17:51:13 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI]
  @in_surcharge_cd NVARCHAR(4)
, @surcharge_data dbo.SURCHARGE_TYPE2 READONLY
, @out_surcharge_cd NVARCHAR(4) OUTPUT
, @out_surcharge_tani NVARCHAR(4) OUTPUT
, @out_surcharge_tuuka NVARCHAR(4) OUTPUT
, @out_surcharge_tanka DECIMAL(12,0) OUTPUT
--売価更新処理を追加 2025/11/27 Totec-S
, @out_baika_tanka DECIMAL(12,0) OUTPUT
--売価更新処理を追加 2025/11/27 Totec-E
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
    -- 変数
	DECLARE @DOCFEECD NVARCHAR(4);
    DECLARE @DOCFEE通貨CD NVARCHAR(4);
    DECLARE @DOCFEE原価CD NVARCHAR(4);
    DECLARE @DOCFEE単価 DECIMAL(12, 0);
    DECLARE @DOCFEE2CD NVARCHAR(4);
    DECLARE @DOCFEE2通貨CD NVARCHAR(4);
    DECLARE @DOCFEE2原価CD NVARCHAR(4);
    DECLARE @DOCFEE2単価 DECIMAL(12, 0);
    DECLARE @THCCD NVARCHAR(4);
    DECLARE @THC通貨CD NVARCHAR(4);
    DECLARE @THC原価CD NVARCHAR(4);
    DECLARE @THC単価 DECIMAL(12, 0);
    DECLARE @LSSCD NVARCHAR(4);
    DECLARE @LSS通貨CD NVARCHAR(4);
    DECLARE @LSS原価CD NVARCHAR(4);
    DECLARE @LSS単価 DECIMAL(12, 0);
    DECLARE @FAFCD NVARCHAR(4);
    DECLARE @FAF通貨CD NVARCHAR(4);
    DECLARE @FAF原価CD NVARCHAR(4);
    DECLARE @FAF単価 DECIMAL(12, 0);
    DECLARE @YASCD NVARCHAR(4);
    DECLARE @YAS通貨CD NVARCHAR(4);
    DECLARE @YAS原価CD NVARCHAR(4);
    DECLARE @YAS単価 DECIMAL(12, 0);
    DECLARE @EBSCD NVARCHAR(4);
    DECLARE @EBS通貨CD NVARCHAR(4);
    DECLARE @EBS原価CD NVARCHAR(4);
    DECLARE @EBS単価 DECIMAL(12, 0);
    DECLARE @CICCD NVARCHAR(4);
    DECLARE @CIC通貨CD NVARCHAR(4);
    DECLARE @CIC原価CD NVARCHAR(4);
    DECLARE @CIC単価 DECIMAL(12, 0);
    DECLARE @EMCCD NVARCHAR(4);
    DECLARE @EMC通貨CD NVARCHAR(4);
    DECLARE @EMC原価CD NVARCHAR(4);
    DECLARE @EMC単価 DECIMAL(12, 0);
    DECLARE @PCSCD NVARCHAR(4);
    DECLARE @PCS通貨CD NVARCHAR(4);
    DECLARE @PCS原価CD NVARCHAR(4);
    DECLARE @PCS単価 DECIMAL(12, 0);
    DECLARE @OBSCD NVARCHAR(4);
    DECLARE @OBS通貨CD NVARCHAR(4);
    DECLARE @OBS原価CD NVARCHAR(4);
    DECLARE @OBS単価 DECIMAL(12, 0);
    DECLARE @PSFCD NVARCHAR(4);
    DECLARE @PSF通貨CD NVARCHAR(4);
    DECLARE @PSF原価CD NVARCHAR(4);
    DECLARE @PSF単価 DECIMAL(12, 0);
    DECLARE @PSSCD NVARCHAR(4);
    DECLARE @PSS通貨CD NVARCHAR(4);
    DECLARE @PSS原価CD NVARCHAR(4);
    DECLARE @PSS単価 DECIMAL(12, 0);
    DECLARE @SEALFEECD NVARCHAR(4);
    DECLARE @SEALFEE通貨CD NVARCHAR(4);
    DECLARE @SEALFEE原価CD NVARCHAR(4);
    DECLARE @SEALFEE単価 DECIMAL(12, 0);
    DECLARE @CMLCD NVARCHAR(4);
    DECLARE @CML通貨CD NVARCHAR(4);
    DECLARE @CML原価CD NVARCHAR(4);
    DECLARE @CML単価 DECIMAL(12, 0);
    DECLARE @AMSCD NVARCHAR(4);
    DECLARE @AMS通貨CD NVARCHAR(4);
    DECLARE @AMS原価CD NVARCHAR(4);
    DECLARE @AMS単価 DECIMAL(12, 0);
    DECLARE @EFFCD NVARCHAR(4);
    DECLARE @EFF通貨CD NVARCHAR(4);
    DECLARE @EFF原価CD NVARCHAR(4);
    DECLARE @EFF単価 DECIMAL(12, 0);
    DECLARE @CAFCD NVARCHAR(4);
    DECLARE @CAF通貨CD NVARCHAR(4);
    DECLARE @CAF原価CD NVARCHAR(4);
    DECLARE @CAF単価 DECIMAL(12, 0);
    DECLARE @CRCCD NVARCHAR(4);
    DECLARE @CRC通貨CD NVARCHAR(4);
    DECLARE @CRC原価CD NVARCHAR(4);
    DECLARE @CRC単価 DECIMAL(12, 0);
    DECLARE @T_SCD NVARCHAR(4);
    DECLARE @T_S通貨CD NVARCHAR(4);
    DECLARE @T_S原価CD NVARCHAR(4);
    DECLARE @T_S単価 DECIMAL(12, 0);
    DECLARE @ADDITIONALCD NVARCHAR(4);
    DECLARE @ADDITIONAL通貨CD NVARCHAR(4);
    DECLARE @ADDITIONAL原価CD NVARCHAR(4);
    DECLARE @ADDITIONAL単価 DECIMAL(12, 0);
    DECLARE @HDSCD NVARCHAR(4);
    DECLARE @HDS通貨CD NVARCHAR(4);
    DECLARE @HDS原価CD NVARCHAR(4);
    DECLARE @HDS単価 DECIMAL(12, 0);
    DECLARE @D_O交換費用_CD NVARCHAR(4);
    DECLARE @D_O交換費用_通貨CD NVARCHAR(4);
    DECLARE @D_O交換費用_原価CD NVARCHAR(4);
    DECLARE @D_O交換費用_単価 DECIMAL(12, 0);
    DECLARE @EMC2CD NVARCHAR(4);
    DECLARE @EMC2通貨CD NVARCHAR(4);
    DECLARE @EMC2原価CD NVARCHAR(4);
    DECLARE @EMC2単価 DECIMAL(12, 0);
    DECLARE @FAF_YAS_EBSCD NVARCHAR(4);
    DECLARE @FAF_YAS_EBS通貨CD NVARCHAR(4);
    DECLARE @FAF_YAS_EBS原価CD NVARCHAR(4);
    DECLARE @FAF_YAS_EBS単価 DECIMAL(12, 0);
    DECLARE @SPCGCD NVARCHAR(4);
    DECLARE @SPCG通貨CD NVARCHAR(4);
    DECLARE @SPCG原価CD NVARCHAR(4);
    DECLARE @SPCG単価 DECIMAL(12, 0);
    DECLARE @予備4CD NVARCHAR(4);
    DECLARE @予備4通貨CD NVARCHAR(4);
    DECLARE @予備4原価CD NVARCHAR(4);
    DECLARE @予備4単価 DECIMAL(12, 0);
    DECLARE @予備5CD NVARCHAR(4);
    DECLARE @予備5通貨CD NVARCHAR(4);
    DECLARE @予備5原価CD NVARCHAR(4);
    DECLARE @予備5単価 DECIMAL(12, 0);
    DECLARE @予備6CD NVARCHAR(4);
    DECLARE @予備6通貨CD NVARCHAR(4);
    DECLARE @予備6原価CD NVARCHAR(4);
    DECLARE @予備6単価 DECIMAL(12, 0);
    DECLARE @予備7CD NVARCHAR(4);
    DECLARE @予備7通貨CD NVARCHAR(4);
    DECLARE @予備7原価CD NVARCHAR(4);
    DECLARE @予備7単価 DECIMAL(12, 0);
    DECLARE @予備8CD NVARCHAR(4);
    DECLARE @予備8通貨CD NVARCHAR(4);
    DECLARE @予備8原価CD NVARCHAR(4);
    DECLARE @予備8単価 DECIMAL(12, 0);
    DECLARE @予備9CD NVARCHAR(4);
    DECLARE @予備9通貨CD NVARCHAR(4);
    DECLARE @予備9原価CD NVARCHAR(4);
    DECLARE @予備9単価 DECIMAL(12, 0);
    DECLARE @予備10CD NVARCHAR(4);
    DECLARE @予備10通貨CD NVARCHAR(4);
    DECLARE @予備10原価CD NVARCHAR(4);
    DECLARE @予備10単価 DECIMAL(12, 0);
    DECLARE @予備11CD NVARCHAR(4);
    DECLARE @予備11通貨CD NVARCHAR(4);
    DECLARE @予備11原価CD NVARCHAR(4);
    DECLARE @予備11単価 DECIMAL(12, 0);
	--売価更新処理を追加 2025/11/27 Totec-S
    DECLARE @売価_DOCFEE単価 DECIMAL(12, 0);
    DECLARE @売価_DOCFEE2単価 DECIMAL(12, 0);
    DECLARE @売価_THC単価 DECIMAL(12, 0);
    DECLARE @売価_LSS単価 DECIMAL(12, 0);
    DECLARE @売価_FAF単価 DECIMAL(12, 0);
    DECLARE @売価_YAS単価 DECIMAL(12, 0);
    DECLARE @売価_EBS単価 DECIMAL(12, 0);
    DECLARE @売価_CIC単価 DECIMAL(12, 0);
    DECLARE @売価_EMC単価 DECIMAL(12, 0);
    DECLARE @売価_PCS単価 DECIMAL(12, 0);
    DECLARE @売価_OBS単価 DECIMAL(12, 0);
    DECLARE @売価_PSF単価 DECIMAL(12, 0);
    DECLARE @売価_PSS単価 DECIMAL(12, 0);
    DECLARE @売価_SEALFEE単価 DECIMAL(12, 0);
    DECLARE @売価_CML単価 DECIMAL(12, 0);
    DECLARE @売価_AMS単価 DECIMAL(12, 0);
    DECLARE @売価_EFF単価 DECIMAL(12, 0);
    DECLARE @売価_CAF単価 DECIMAL(12, 0);
    DECLARE @売価_CRC単価 DECIMAL(12, 0);
    DECLARE @売価_T_S単価 DECIMAL(12, 0);
    DECLARE @売価_ADDITIONAL単価 DECIMAL(12, 0);
    DECLARE @売価_HDS単価 DECIMAL(12, 0);
    DECLARE @売価_D_O交換費用2単価 DECIMAL(12, 0);
    DECLARE @売価_D_OFEE2単価 DECIMAL(12, 0);
    DECLARE @売価_CFSCHG単価 DECIMAL(12, 0);
    DECLARE @売価_DRS単価 DECIMAL(12, 0);
    DECLARE @売価_HDC単価 DECIMAL(12, 0);
    DECLARE @売価_搬出料単価 DECIMAL(12, 0);
    DECLARE @売価_EMC2単価 DECIMAL(12, 0);
    DECLARE @売価_FAF_YAS_EBS単価 DECIMAL(12, 0);
    DECLARE @売価_SPCG単価 DECIMAL(12, 0);
    DECLARE @売価_予備4単価 DECIMAL(12, 0);
    DECLARE @売価_予備5単価 DECIMAL(12, 0);
    DECLARE @売価_予備6単価 DECIMAL(12, 0);
    DECLARE @売価_予備7単価 DECIMAL(12, 0);
    DECLARE @売価_予備8単価 DECIMAL(12, 0);
    DECLARE @売価_予備9単価 DECIMAL(12, 0);
    DECLARE @売価_予備10単価 DECIMAL(12, 0);
    DECLARE @売価_予備11単価 DECIMAL(12, 0);
	--売価更新処理を追加 2025/11/27 Totec-E

	 --値のセット
	SELECT TOP 1
	    @DOCFEECD = DOCFEECD
      , @DOCFEE通貨CD = DOCFEE通貨CD
      , @DOCFEE原価CD = DOCFEE原価CD
      , @DOCFEE単価 = DOCFEE単価
      , @DOCFEE2CD = DOCFEE2CD
      , @DOCFEE2通貨CD = DOCFEE2通貨CD
      , @DOCFEE2原価CD = DOCFEE2原価CD
      , @DOCFEE2単価 = DOCFEE2単価
      , @THCCD = THCCD
      , @THC通貨CD = THC通貨CD
      , @THC原価CD = THC原価CD
      , @THC単価 = THC単価
      , @LSSCD = LSSCD
      , @LSS通貨CD = LSS通貨CD
      , @LSS原価CD = LSS原価CD
      , @LSS単価 = LSS単価
      , @FAFCD = FAFCD
      , @FAF通貨CD = FAF通貨CD
      , @FAF原価CD = FAF原価CD
      , @FAF単価 = FAF単価
      , @YASCD = YASCD
      , @YAS通貨CD = YAS通貨CD
      , @YAS原価CD = YAS原価CD
      , @YAS単価 = YAS単価
      , @EBSCD = EBSCD
      , @EBS通貨CD = EBS通貨CD
      , @EBS原価CD = EBS原価CD
      , @EBS単価 = EBS単価
      , @CICCD = CICCD
      , @CIC通貨CD = CIC通貨CD
      , @CIC原価CD = CIC原価CD
      , @CIC単価 = CIC単価
      , @EMCCD = EMCCD
      , @EMC通貨CD = EMC通貨CD
      , @EMC原価CD = EMC原価CD
      , @EMC単価 = EMC単価
      , @PCSCD = PCSCD
      , @PCS通貨CD = PCS通貨CD
      , @PCS原価CD = PCS原価CD
      , @PCS単価 = PCS単価
      , @OBSCD = OBSCD
      , @OBS通貨CD = OBS通貨CD
      , @OBS原価CD = OBS原価CD
      , @OBS単価 = OBS単価
      , @PSFCD = PSFCD
      , @PSF通貨CD = PSF通貨CD
      , @PSF原価CD = PSF原価CD
      , @PSF単価 = PSF単価
      , @PSSCD = PSSCD
      , @PSS通貨CD = PSS通貨CD
      , @PSS原価CD = PSS原価CD
      , @PSS単価 = PSS単価
      , @SEALFEECD = SEALFEECD
      , @SEALFEE通貨CD = SEALFEE通貨CD
      , @SEALFEE原価CD = SEALFEE原価CD
      , @SEALFEE単価 = SEALFEE単価
      , @CMLCD = CMLCD
      , @CML通貨CD = CML通貨CD
      , @CML原価CD = CML原価CD
      , @CML単価 = CML単価
      , @AMSCD = AMSCD
      , @AMS通貨CD = AMS通貨CD
      , @AMS原価CD = AMS原価CD
      , @AMS単価 = AMS単価
      , @EFFCD = EFFCD
      , @EFF通貨CD = EFF通貨CD
      , @EFF原価CD = EFF原価CD
      , @EFF単価 = EFF単価
      , @CAFCD = CAFCD
      , @CAF通貨CD = CAF通貨CD
      , @CAF原価CD = CAF原価CD
      , @CAF単価 = CAF単価
      , @CRCCD = CRCCD
      , @CRC通貨CD = CRC通貨CD
      , @CRC原価CD = CRC原価CD
      , @CRC単価 = CRC単価
      , @T_SCD = T_SCD
      , @T_S通貨CD = T_S通貨CD
      , @T_S原価CD = T_S原価CD
      , @T_S単価 = T_S単価
      , @ADDITIONALCD = ADDITIONALCD
      , @ADDITIONAL通貨CD = ADDITIONAL通貨CD
      , @ADDITIONAL原価CD = ADDITIONAL原価CD
      , @ADDITIONAL単価 = ADDITIONAL単価
      , @HDSCD = HDSCD
      , @HDS通貨CD = HDS通貨CD
      , @HDS原価CD = HDS原価CD
      , @HDS単価 = HDS単価
      , @D_O交換費用_CD = D_O交換費用2CD
      , @D_O交換費用_通貨CD = D_O交換費用2通貨CD
      , @D_O交換費用_原価CD = D_O交換費用2原価CD
      , @D_O交換費用_単価 = D_O交換費用2単価
      , @EMC2CD = EMC2CD
      , @EMC2通貨CD = EMC2通貨CD
      , @EMC2原価CD = EMC2原価CD
      , @EMC2単価 = EMC2単価
      , @FAF_YAS_EBSCD = FAF_YAS_EBSCD
      , @FAF_YAS_EBS通貨CD = FAF_YAS_EBS通貨CD
      , @FAF_YAS_EBS原価CD = FAF_YAS_EBS原価CD
      , @FAF_YAS_EBS単価 = FAF_YAS_EBS単価
      , @SPCGCD = SPCGCD
      , @SPCG通貨CD = SPCG通貨CD
      , @SPCG原価CD = SPCG原価CD
      , @SPCG単価 = SPCG単価
      , @予備4CD = 予備4CD
      , @予備4通貨CD = 予備4通貨CD
      , @予備4原価CD = 予備4原価CD
      , @予備4単価 = 予備4単価
      , @予備5CD = 予備5CD
      , @予備5通貨CD = 予備5通貨CD
      , @予備5原価CD = 予備5原価CD
      , @予備5単価 = 予備5単価
      , @予備6CD = 予備6CD
      , @予備6通貨CD = 予備6通貨CD
      , @予備6原価CD = 予備6原価CD
      , @予備6単価 = 予備6単価
      , @予備7CD = 予備7CD
      , @予備7通貨CD = 予備7通貨CD
      , @予備7原価CD = 予備7原価CD
      , @予備7単価 = 予備7単価
      , @予備8CD = 予備8CD
      , @予備8通貨CD = 予備8通貨CD
      , @予備8原価CD = 予備8原価CD
      , @予備8単価 = 予備8単価
      , @予備9CD = 予備9CD
      , @予備9通貨CD = 予備9通貨CD
      , @予備9原価CD = 予備9原価CD
      , @予備9単価 = 予備9単価
      , @予備10CD = 予備10CD
      , @予備10通貨CD = 予備10通貨CD
      , @予備10原価CD = 予備10原価CD
      , @予備10単価 = 予備10単価
      , @予備11CD = 予備11CD
      , @予備11通貨CD = 予備11通貨CD
      , @予備11原価CD = 予備11原価CD
      , @予備11単価 = 予備11単価
	--売価更新処理を追加 2025/11/27 Totec-S
      , @売価_DOCFEE単価 = 売価_DOCFEE単価
      , @売価_DOCFEE2単価 = 売価_DOCFEE2単価
      , @売価_THC単価 = 売価_THC単価
      , @売価_LSS単価 = 売価_LSS単価
      , @売価_FAF単価 = 売価_FAF単価
      , @売価_YAS単価 = 売価_YAS単価
      , @売価_EBS単価 = 売価_EBS単価
      , @売価_CIC単価 = 売価_CIC単価
      , @売価_EMC単価 = 売価_EMC単価
      , @売価_PCS単価 = 売価_PCS単価
      , @売価_OBS単価 = 売価_OBS単価
      , @売価_PSF単価 = 売価_PSF単価
      , @売価_PSS単価 = 売価_PSS単価
      , @売価_SEALFEE単価 = 売価_SEALFEE単価
      , @売価_CML単価 = 売価_CML単価
      , @売価_AMS単価 = 売価_AMS単価
      , @売価_EFF単価 = 売価_EFF単価
      , @売価_CAF単価 = 売価_CAF単価
      , @売価_CRC単価 = 売価_CRC単価
      , @売価_T_S単価 = 売価_T_S単価
      , @売価_ADDITIONAL単価 = 売価_ADDITIONAL単価
      , @売価_HDS単価 = 売価_HDS単価
      , @売価_D_O交換費用2単価 = 売価_D_O交換費用2単価
      , @売価_D_OFEE2単価 = 売価_D_OFEE2単価
      , @売価_CFSCHG単価 = 売価_CFSCHG単価
      , @売価_DRS単価 = 売価_DRS単価
      , @売価_HDC単価 = 売価_HDC単価
      , @売価_搬出料単価 = 売価_搬出料単価
      , @売価_EMC2単価 = 売価_EMC2単価
      , @売価_FAF_YAS_EBS単価 = 売価_FAF_YAS_EBS単価
      , @売価_SPCG単価 = 売価_SPCG単価
      , @売価_予備4単価 = 売価_予備4単価
      , @売価_予備5単価 = 売価_予備5単価
      , @売価_予備6単価 = 売価_予備6単価
      , @売価_予備7単価 = 売価_予備7単価
      , @売価_予備8単価 = 売価_予備8単価
      , @売価_予備9単価 = 売価_予備9単価
      , @売価_予備10単価 = 売価_予備10単価
      , @売価_予備11単価 = 売価_予備11単価
	--売価更新処理を追加 2025/11/27 Totec-E
	FROM
	  @surcharge_data


    --DOCFEE
	IF @in_surcharge_cd = @DOCFEECD
	  BEGIN
	    SET @out_surcharge_cd = @DOCFEECD
	    SET @out_surcharge_tani = @DOCFEE通貨CD
	    SET @out_surcharge_tuuka = @DOCFEE原価CD
	    SET @out_surcharge_tanka = @DOCFEE単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_DOCFEE単価
	  END;
    -- DOCFEE2
	ELSE IF @in_surcharge_cd = @DOCFEE2CD
      BEGIN
        SET @out_surcharge_cd = @DOCFEE2CD
        SET @out_surcharge_tani = @DOCFEE2通貨CD
        SET @out_surcharge_tuuka = @DOCFEE2原価CD
        SET @out_surcharge_tanka = @DOCFEE2単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_DOCFEE2単価
      END;
    -- THC
	ELSE IF @in_surcharge_cd = @THCCD
    BEGIN
      SET @out_surcharge_cd = @THCCD
      SET @out_surcharge_tani = @THC通貨CD
      SET @out_surcharge_tuuka = @THC原価CD
      SET @out_surcharge_tanka = @THC単価
	  --売価更新処理を追加 2025/11/27 Totec
	  SET @out_baika_tanka = @売価_THC単価
    END;
    -- LSS
	ELSE IF @in_surcharge_cd = @LSSCD
      BEGIN
        SET @out_surcharge_cd = @LSSCD
        SET @out_surcharge_tani = @LSS通貨CD
        SET @out_surcharge_tuuka = @LSS原価CD
        SET @out_surcharge_tanka = @LSS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_LSS単価
      END;
    -- FAF
	ELSE IF @in_surcharge_cd = @FAFCD
      BEGIN
        SET @out_surcharge_cd = @FAFCD
        SET @out_surcharge_tani = @FAF通貨CD
        SET @out_surcharge_tuuka = @FAF原価CD
        SET @out_surcharge_tanka = @FAF単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_FAF単価
      END;
    -- YAS
	ELSE IF @in_surcharge_cd = @YASCD
      BEGIN
        SET @out_surcharge_cd = @YASCD
        SET @out_surcharge_tani = @YAS通貨CD
        SET @out_surcharge_tuuka = @YAS原価CD
        SET @out_surcharge_tanka = @YAS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_YAS単価
      END;
    -- EBS
	ELSE IF @in_surcharge_cd = @EBSCD
      BEGIN
        SET @out_surcharge_cd    = @EBSCD
        SET @out_surcharge_tani  = @EBS通貨CD
        SET @out_surcharge_tuuka = @EBS原価CD
        SET @out_surcharge_tanka = @EBS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_EBS単価
      END;
    -- CIC
	ELSE IF @in_surcharge_cd = @CICCD
      BEGIN
        SET @out_surcharge_cd    = @CICCD
        SET @out_surcharge_tani  = @CIC通貨CD
        SET @out_surcharge_tuuka = @CIC原価CD
        SET @out_surcharge_tanka = @CIC単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_CIC単価
      END;
    -- EMC
	ELSE IF @in_surcharge_cd = @EMCCD
      BEGIN
        SET @out_surcharge_cd    = @EMCCD
        SET @out_surcharge_tani  = @EMC通貨CD
        SET @out_surcharge_tuuka = @EMC原価CD
        SET @out_surcharge_tanka = @EMC単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_EMC単価
      END;
    -- PCS
	ELSE IF @in_surcharge_cd = @PCSCD
      BEGIN
        SET @out_surcharge_cd    = @PCSCD
        SET @out_surcharge_tani  = @PCS通貨CD
        SET @out_surcharge_tuuka = @PCS原価CD
        SET @out_surcharge_tanka = @PCS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_PCS単価
      END;
    -- OBS
	ELSE IF @in_surcharge_cd = @OBSCD
      BEGIN
        SET @out_surcharge_cd    = @OBSCD
        SET @out_surcharge_tani  = @OBS通貨CD
        SET @out_surcharge_tuuka = @OBS原価CD
        SET @out_surcharge_tanka = @OBS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_OBS単価
      END;
    -- PSF
	ELSE IF @in_surcharge_cd = @PSFCD
      BEGIN
        SET @out_surcharge_cd    = @PSFCD
        SET @out_surcharge_tani  = @PSF通貨CD
        SET @out_surcharge_tuuka = @PSF原価CD
        SET @out_surcharge_tanka = @PSF単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_PSF単価
      END;
    -- PSS
	ELSE IF @in_surcharge_cd = @PSSCD
      BEGIN
        SET @out_surcharge_cd    = @PSSCD
        SET @out_surcharge_tani  = @PSS通貨CD
        SET @out_surcharge_tuuka = @PSS原価CD
        SET @out_surcharge_tanka = @PSS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_PSS単価
      END;
    -- SEALFEE
	ELSE IF @in_surcharge_cd = @SEALFEECD
      BEGIN
        SET @out_surcharge_cd    = @SEALFEECD
        SET @out_surcharge_tani  = @SEALFEE通貨CD
        SET @out_surcharge_tuuka = @SEALFEE原価CD
        SET @out_surcharge_tanka = @SEALFEE単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_SEALFEE単価
      END;
    -- CML
	ELSE IF @in_surcharge_cd = @CMLCD
      BEGIN
        SET @out_surcharge_cd    = @CMLCD
        SET @out_surcharge_tani  = @CML通貨CD
        SET @out_surcharge_tuuka = @CML原価CD
        SET @out_surcharge_tanka = @CML単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_CML単価
      END;
    -- AMS
	ELSE IF @in_surcharge_cd = @AMSCD
      BEGIN
        SET @out_surcharge_cd    = @AMSCD
        SET @out_surcharge_tani  = @AMS通貨CD
        SET @out_surcharge_tuuka = @AMS原価CD
        SET @out_surcharge_tanka = @AMS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_AMS単価
      END;
    -- EFF
	ELSE IF @in_surcharge_cd = @EFFCD
      BEGIN
        SET @out_surcharge_cd    = @EFFCD
        SET @out_surcharge_tani  = @EFF通貨CD
        SET @out_surcharge_tuuka = @EFF原価CD
        SET @out_surcharge_tanka = @EFF単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_EFF単価
      END;
    -- CAF
	ELSE IF @in_surcharge_cd = @CAFCD
      BEGIN
        SET @out_surcharge_cd    = @CAFCD
        SET @out_surcharge_tani  = @CAF通貨CD
        SET @out_surcharge_tuuka = @CAF原価CD
        SET @out_surcharge_tanka = @CAF単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_CAF単価
      END;
    -- CRC
	ELSE IF @in_surcharge_cd = @CRCCD
      BEGIN
        SET @out_surcharge_cd    = @CRCCD
        SET @out_surcharge_tani  = @CRC通貨CD
        SET @out_surcharge_tuuka = @CRC原価CD
        SET @out_surcharge_tanka = @CRC単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_CRC単価
      END;
    -- T_S
	ELSE IF @in_surcharge_cd = @T_SCD
      BEGIN
        SET @out_surcharge_cd    = @T_SCD
        SET @out_surcharge_tani  = @T_S通貨CD
        SET @out_surcharge_tuuka = @T_S原価CD
        SET @out_surcharge_tanka = @T_S単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_T_S単価
      END;
    -- ADDITIONAL
	ELSE IF @in_surcharge_cd = @ADDITIONALCD
      BEGIN
        SET @out_surcharge_cd    = @ADDITIONALCD
        SET @out_surcharge_tani  = @ADDITIONAL通貨CD
        SET @out_surcharge_tuuka = @ADDITIONAL原価CD
        SET @out_surcharge_tanka = @ADDITIONAL単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_ADDITIONAL単価
      END;
    -- HDS
	ELSE IF @in_surcharge_cd = @HDSCD
      BEGIN
        SET @out_surcharge_cd    = @HDSCD
        SET @out_surcharge_tani  = @HDS通貨CD
        SET @out_surcharge_tuuka = @HDS原価CD
        SET @out_surcharge_tanka = @HDS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_HDS単価
      END;
    -- D_O交換費用2
	ELSE IF @in_surcharge_cd = @D_O交換費用_CD
      BEGIN
        SET @out_surcharge_cd    = @D_O交換費用_CD
        SET @out_surcharge_tani  = @D_O交換費用_通貨CD
        SET @out_surcharge_tuuka = @D_O交換費用_原価CD
        SET @out_surcharge_tanka = @D_O交換費用_単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_D_O交換費用2単価
      END;
    -- 予備1
	ELSE IF @in_surcharge_cd = @EMC2CD
      BEGIN
        SET @out_surcharge_cd    = @EMC2CD
        SET @out_surcharge_tani  = @EMC2通貨CD
        SET @out_surcharge_tuuka = @EMC2原価CD
        SET @out_surcharge_tanka = @EMC2単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_EMC2単価
      END;
    -- FAF_YAS_EBS
	ELSE IF @in_surcharge_cd = @FAF_YAS_EBSCD
      BEGIN
        SET @out_surcharge_cd    = @FAF_YAS_EBSCD
        SET @out_surcharge_tani  = @FAF_YAS_EBS通貨CD
        SET @out_surcharge_tuuka = @FAF_YAS_EBS原価CD
        SET @out_surcharge_tanka = @FAF_YAS_EBS単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_FAF_YAS_EBS単価
      END;
    -- SPCG
	ELSE IF @in_surcharge_cd = @SPCGCD
      BEGIN
        SET @out_surcharge_cd    = @SPCGCD
        SET @out_surcharge_tani  = @SPCG通貨CD
        SET @out_surcharge_tuuka = @SPCG原価CD
        SET @out_surcharge_tanka = @SPCG単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_SPCG単価
      END;
    -- 予備4
	ELSE IF @in_surcharge_cd = @予備4CD
     BEGIN
       SET @out_surcharge_cd    = @予備4CD
       SET @out_surcharge_tani  = @予備4通貨CD
       SET @out_surcharge_tuuka = @予備4原価CD
       SET @out_surcharge_tanka = @予備4単価
	   --売価更新処理を追加 2025/11/27 Totec
	   SET @out_baika_tanka = @売価_予備4単価
     END;
    -- 予備5
	ELSE IF @in_surcharge_cd = @予備5CD
      BEGIN
        SET @out_surcharge_cd    = @予備5CD
        SET @out_surcharge_tani  = @予備5通貨CD
        SET @out_surcharge_tuuka = @予備5原価CD
        SET @out_surcharge_tanka = @予備5単価
		--売価更新処理を追加 2025/11/27 Totec
	    SET @out_baika_tanka = @売価_予備5単価
      END;
    -- 予備6
	ELSE IF @in_surcharge_cd = @予備6CD
      BEGIN
        SET @out_surcharge_cd    = @予備6CD
        SET @out_surcharge_tani  = @予備6通貨CD
        SET @out_surcharge_tuuka = @予備6原価CD
        SET @out_surcharge_tanka = @予備6単価
		--売価更新処理を追加 2025/11/27 Totec
	    SET @out_baika_tanka = @売価_予備6単価
      END;
    -- 予備7
	ELSE IF @in_surcharge_cd = @予備7CD
      BEGIN
        SET @out_surcharge_cd    = @予備7CD
        SET @out_surcharge_tani  = @予備7通貨CD
        SET @out_surcharge_tuuka = @予備7原価CD
        SET @out_surcharge_tanka = @予備7単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_予備7単価
      END;
    -- 予備8
	ELSE IF @in_surcharge_cd = @予備8CD
      BEGIN
        SET @out_surcharge_cd    = @予備8CD
        SET @out_surcharge_tani  = @予備8通貨CD
        SET @out_surcharge_tuuka = @予備8原価CD
        SET @out_surcharge_tanka = @予備8単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_予備8単価
      END;
    -- 予備9
	ELSE IF @in_surcharge_cd = @予備9CD
      BEGIN
        SET @out_surcharge_cd    = @予備9CD
        SET @out_surcharge_tani  = @予備9通貨CD
        SET @out_surcharge_tuuka = @予備9原価CD
        SET @out_surcharge_tanka = @予備9単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_予備9単価
      END;
    -- 予備10
	ELSE IF @in_surcharge_cd = @予備10CD
      BEGIN
        SET @out_surcharge_cd    = @予備10CD
        SET @out_surcharge_tani  = @予備10通貨CD
        SET @out_surcharge_tuuka = @予備10原価CD
        SET @out_surcharge_tanka = @予備10単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_予備10単価
      END;
    -- 予備11
	ELSE IF @in_surcharge_cd = @予備11CD
      BEGIN
        SET @out_surcharge_cd    = @予備11CD
        SET @out_surcharge_tani  = @予備11通貨CD
        SET @out_surcharge_tuuka = @予備11原価CD
        SET @out_surcharge_tanka = @予備11単価
		--売価更新処理を追加 2025/11/27 Totec
		SET @out_baika_tanka = @売価_予備11単価
      END;
	ELSE
	  BEGIN
        SET @out_surcharge_cd    = @in_surcharge_cd
        SET @out_surcharge_tani  = NULL
        SET @out_surcharge_tuuka = NULL
        SET @out_surcharge_tanka = NULL
      END;

    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
	SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;


GO

