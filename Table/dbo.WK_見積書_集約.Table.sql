USE [testfg]
GO
/****** Object:  Table [dbo].[WK_見積書_集約]    Script Date: 2024/11/14 16:51:10 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WK_見積書_集約](
	[見積NO] [nvarchar](14) NOT NULL,
	[担当者] [nvarchar](30) NOT NULL,
	[集約NO] [int] NOT NULL,
	[積み地] [nvarchar](5) NULL,
	[揚げ地] [nvarchar](max) NULL,
	[使用船社] [nvarchar](3) NULL,
	[ルートCD] [nvarchar](5) NULL,
	[適用] [nvarchar](max) NULL,
	[Freight区分] [nvarchar](2) NULL,
	[運賃通貨CD] [nvarchar](4) NULL,
	[運賃] [decimal](12, 0) NULL,
	[FAF通貨CD] [nvarchar](4) NULL,
	[FAF単価] [decimal](12, 0) NULL,
	[YAS通貨CD] [nvarchar](4) NULL,
	[YAS単価] [decimal](12, 0) NULL,
	[LSS_OBS通貨CD] [nvarchar](4) NULL,
	[LSS_OBS単価] [decimal](12, 0) NULL,
	[CIC通貨CD] [nvarchar](4) NULL,
	[CIC単価] [decimal](12, 0) NULL,
	[CML通貨CD] [nvarchar](4) NULL,
	[CML単価] [decimal](12, 0) NULL,
	[EMC通貨CD] [nvarchar](4) NULL,
	[EMC単価] [decimal](12, 0) NULL,
	[CRC通貨CD] [nvarchar](4) NULL,
	[CRC単価] [decimal](12, 0) NULL,
	[PCS通貨CD] [nvarchar](4) NULL,
	[PCS単価] [decimal](12, 0) NULL,
	[PSS通貨CD] [nvarchar](4) NULL,
	[PSS単価] [decimal](12, 0) NULL,
	[GRI通貨CD] [nvarchar](4) NULL,
	[GRI単価] [decimal](12, 0) NULL,
	[その他_\_通貨CD] [nvarchar](4) NULL,
	[その他_\_単価] [decimal](12, 0) NULL,
	[その他_US$_通貨CD] [nvarchar](4) NULL,
	[その他_US$_単価] [decimal](12, 0) NULL,
	[HDS通貨CD] [nvarchar](4) NULL,
	[HDS単価] [decimal](12, 0) NULL,
	[THC通貨CD] [nvarchar](4) NULL,
	[THC単価] [decimal](12, 0) NULL,
	[DOCFEE通貨CD] [nvarchar](4) NULL,
	[DOCFEE単価] [decimal](12, 0) NULL,
	[D_OFEE通貨CD] [nvarchar](4) NULL,
	[D_OFEE単価] [decimal](12, 0) NULL,
	[合計金額] [decimal](12, 0) NULL,
	[特記] [nvarchar](100) NULL,
	[TTS通貨CD] [nvarchar](4) NULL,
	[TTS単価] [decimal](12, 0) NULL,
	[契約期間終了日] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[見積NO] ASC,
	[担当者] ASC,
	[集約NO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
