USE [testfg]
GO
/****** Object:  Table [dbo].[T_LOG_SYSTEM]    Script Date: 2024/08/02 11:09:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[T_LOG_SYSTEM](
	[LogNo] [bigint] IDENTITY(1,1) NOT NULL,
	[LogKbnName] [nvarchar](20) NULL,
	[LogMessage] [nvarchar](4000) NULL,
	[CreateUserID] [nvarchar](100) NULL,
	[CreateProgramID] [nvarchar](100) NULL,
	[CreateDateTime] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[LogNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[T_LOG_SYSTEM] ADD  DEFAULT (getdate()) FOR [CreateDateTime]
GO
