Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40446606A329
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qDN1oj24;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PGPwUP/k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 145EC60F6F;
	Thu, 17 Dec 2026 18:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Ha3ExDYzNqS; Thu, 17 Dec 2026 18:26:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BABE860F72
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531988;
	b=h+oswJ7GslkDkwwvswQcCHVOne/8j8qQJj3GrG5KpaMi1Omd+qgaZXMOiAxm/vUD1yr2
	 QqrP0+uUrS+4Y+I6y1Oqxd2fZ2b8el/xScyCTdBbHMPfl3q+YWVsKzdg7kwZqd7ws3oYW
	 k2QBVyUNPLmvp4R8fViVwQVzTzbYlIy58L0LS3yMvuhLVjeky6Nt+3MoJpRtFzdtADCmf
	 0q4dHjgCb0IDwGYSp4xOiF5JyrGnVUEZQ5cHcfWZ2VY2fE5aUXM0MD40O2vZTwezpeVAs
	 NAELH8t6q9d8I1p9cXQPYwUKVO9iXmQES8cnrTLiyfDD97x1qhSaZeEYM/a1NeWbXZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HmxcLDVerNKGI0HeYjPJO1ZVkSJICthpI2iaY8/YsA0=;
	b=g2cjO3EPI7MN9AEfB932ydKNAHdp2mvkAIh5+nGsRAMq2A9dxCup4hp6jHPwIPy72GUH
	 RIh7oWPs/vJqJYCgG9MXRiFW1UOcPgRcHmj3LXm/Fcg0Pc11O34ixbM8eOjl2CnuiP9VE
	 2uLn3rGtPkMM3osiEWRg9zJ1PfQQxngbtB1iH+xxR2TBPyoyUWqREN7AKi9XJ94/j5rjk
	 w663UCJiF/lwbs2VwDjbioQRlYxZ3qZM43f/Nk7LHPNndYiGC8gdqNbsKjur0SbBliqRg
	 MtzwlX9C3G+lna7yrhniXTPJ0f0uiEI9YXGOzJuBQDW6eMn88dMkM//jjZEbz3TEVcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797531988;
	bh=HmxcLDVerNKGI0HeYjPJO1ZVkSJICthpI2iaY8/YsA0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qDN1oj24gMJc9ptyjeYmpUNMbV+HrQBJegkggw2Lm1RAvveblnvuHeNUHepSeBHYU
	 rmSoSiFhOCsE/YhDMAwAps0Rr8jtbcFP/xxWn9Ka7gt4Ba3/Vg15Q/+CYajDSmFN/a
	 zuQFOgOqBe0j8t3MaY5TRZtXfuVV4thSHYr7X2+Z9GnN2LnnDzspmEG3nJ9HdTYdT2
	 lLPH/Lwf3S3VZj6uHTgF8rmR3RIhNGeUiH3HdAm415IdyxN6w/gaqnUCVd/6i1/L9n
	 B6RYNKJ48bB+Kxz+7eYXZ8+LXdC8CFLOs1JwLJSyQEpKTGPNNticzJshHszo77jP6c
	 dbk97scjfxz1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BABE860F72;
	Thu, 17 Dec 2026 18:26:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 76D70D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5C458406E7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HHDCzUCBHvKt for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 09:16:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2A4EB4067E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.93.196.34
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.93.196.34;
 helo=sa9pr02cu001.outbound.protection.outlook.com;
 envelope-from=icheng@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=PGPwUP/k
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013034.outbound.protection.outlook.com
 [40.93.196.34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2A4EB4067E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HmxcLDVerNKGI0HeYjPJO1ZVkSJICthpI2iaY8/YsA0=;
 b=PGPwUP/k8FLWO0RVQt8j2+6vCQQyiy/q1jVOxsGjOdYtAQOgzjWS/QGhI/Jd5NG7lp5/1FhJhnFCWqrfXdrS3HqNXLJjMwSe2jlQM8Neb6h1JaYEw8EojAIDDQZlV2gG39Ul7zpSpbzg0G3zQqFu+Mq0LxbK9k09YBML/D2EQMgrt8ZYEzW0fqM08sZJKlbsVBH04MJVWhMsXGLmn4JjmT9EbJoCcYtUUY3HcOWQNrnCfuIJqbat0Afiv8MpbCEGKUBDTk5JRM+ycZtHbi/bMT4cOGffPJLazx4wEEFTVWrzBsMpLs8jdV53hHCEjibXgzHwas3gzM6MlA+EV7K4cQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:16:26 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:16:26 +0000
From: Richard Cheng <icheng@nvidia.com>
To: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
 dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com,
 djbw@kernel.org, karol.wachowski@linux.intel.com,
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org,
 yangxingui@huawei.com, James.Bottomley@HansenPartnership.com,
 mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
 linux-crypto@vger.kernel.org, qat-linux@intel.com,
 dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com,
 kaihengf@nvidia.com, kobak@nvidia.com, Richard Cheng <icheng@nvidia.com>
Subject: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Date: Thu, 17 Dec 2026 17:16:10 +0800
Message-ID: <20261217091617.24097-1-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0010.apcprd04.prod.outlook.com
 (2603:1096:4:197::11) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|BY5PR12MB4099:EE_
X-MS-Office365-Filtering-Correlation-Id: e361c40a-391e-4ca5-5cad-08df5c1e6d03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|921020|10067099003|56012099006|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: yxxOF+/bTM7qkEovq6+zTRltKnNJl13Muqm4tk8acV0ZR1ySt970At+Wh+Mq7hvTxm5N3q9JFJDvvaoQ5u1EJRz4OzkwR0JocfwEHfemW2vxA86Z5WGyI7Y9wQE+laH0cAbBUncxb1CpJKmyvkFzsyoC7HeAd9NhtrCzZJW9Yi5jeOrjjtPSvaJjFWg4850kFrpvky5qfA7CmUR1u/aeToR/Q51p5C6CzVZTQijYNvCLwWVnlrio3MyOQp1xxGtWKR7S3PQgSVTFHsp02NX00AOKr9awBN7ySECyCXWtWNIEqJZQaFCVo4DmIbdAL3wCng8etVcf+bjIP2XcVG0W2+Ln4TA0zwkYL3Ha/GW5MON3ejI9rGRqH+OcFoiv0S3UJjFcaTOMBjok+NSoRcBsljaiJQOyD2fOJD2/T3i1XzoZlTQUptIQvqnDrsUfQtE0isn2TLkHXPupr8eE3Zs8gJ+HrmmF161QELtO2A3lnxmaT+7+UADczuECJlpoHvGerCOzA6doNMVuRMo4ur5OpZ7Eo0uUDlhwGNvOMTYG8LFr9yQchSTfRDoL2/959yykywhvwxCdnIaCWdyVJtGNsbviB8tn8FfSagFGNBcc2z0v2MmLeaG/J4Z/sQ+jl25m38eKl8sHNb5whQAYdfC7sFbt3ZMFqPgpkGky8v1arhwfGYu8Pvs3uuRnYmTAuph+8An1tH5hK3j/x9F+43cMfw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sOOYECAxFoNcWFVyjDENtEVmrTSifkwh+9h/t9p69bRTiM+cIyxM4g2QYOzz?=
 =?us-ascii?Q?LcniJLGrqQdISrq4LphATA6NRlr+7vhWxIuf4XfDZpSqsx9pFLgiJM4n+9ae?=
 =?us-ascii?Q?NahZrTtjMVnF/FgFxo91vXKuqBQ18noesGU22fr3+jlOjp1q63OnUD2T0DNf?=
 =?us-ascii?Q?KGzQE24YIcCgcIxx2UBhaKV9er+kVIdkeAjoRSfH14QNOkukS1ArP6/+Lqp0?=
 =?us-ascii?Q?ZFhdzutc431RdiEze9XwQpBQTY5+z7bIe9/lj2nVKiGo3hI0uhv1K0omNrMq?=
 =?us-ascii?Q?sjloRAUO4kSiT05K/yMjK56GPFQt/mUFMpmlSF+6V0x38Pes5RjKrFR89YZL?=
 =?us-ascii?Q?h9lHGxruYmix0qEDYPunBcIQlaMp4hv5nGoKvnSvYXfIeN+a/W2v3Z3q7CuO?=
 =?us-ascii?Q?/ofUQizsGLh1Nr/yxdYTJN9npyriO+vk4FnHc/XrHopq2rqD+2Ir9mcS1TDS?=
 =?us-ascii?Q?DXrMOoVkRQzcQQH0Hzw4R6VAYmcrWGPjAIVFQtIso0tkKGo3A+i9B1E4LbA2?=
 =?us-ascii?Q?a8eV3JUE040jNR6jEpa+1IiVH9qPQkBdpAEFJn77xvf3ulSL46zkIWr6C70F?=
 =?us-ascii?Q?nFJilr5xJ6zQVkCfCql8dqGhf4cfeDhlCp6o+h46uRM6uJNooRmgYAtvpJL2?=
 =?us-ascii?Q?l8kyC6ToCw0Nx6y5dZNZ1VLkmzOT+V3JztIUGSOz5kQrxIfpMXLzEOQRW6FH?=
 =?us-ascii?Q?2FuSqX9APq/iXbdn5NY0yZKw1lfIqwyu/ultqx+OHnkFox6DPFb49nF7ul6d?=
 =?us-ascii?Q?BogBv6+byns0wbxeSXCO7/yfn9vgnl/eIc+uhhvWmrW9Irl/ZAK8zxu7HGFL?=
 =?us-ascii?Q?sb9SXGslFwbczpT5abKhq5syZnn8vM04Cglfr9G6LH4Qk/5mAZfFZgv3KhEc?=
 =?us-ascii?Q?PWkXUjhHyHx91NrOXkiceDwbgdxKCIsTc+cBnqzJ+99EH5JrRhjNnCdPOFqB?=
 =?us-ascii?Q?UkewPIOU9v4CJII1/PdHdL1xBT88EewzmommYpiSansmg9U4Qtgu5zIlhpUo?=
 =?us-ascii?Q?MdncJi4RDK0L9DUP6Zw47Jx36gHjp+WH6ch3uAtEPrlH0hDJeJoRPTykebbP?=
 =?us-ascii?Q?cCn1/T55IL1Xt2icFu8EQtsel+bQOSX8dj4Vw/9SAQPgPNxO4YvX7Gislflq?=
 =?us-ascii?Q?RP6bMhLjHc23nqmqE5SfCifKF0f8eNJwV28SpGjQd7TJCZD03aDS+GG6wO3z?=
 =?us-ascii?Q?1Z4dYR5xib8+aYmQay1Yj2ZsNSxBBjb0lvawLpkSk19Jg4Wv/n4COs1ytzx6?=
 =?us-ascii?Q?9Tv1lU3q01Ya1J3ZfW4Mla+LoX6WBBMkZ6uN5vlS4P6c7C/3lJNPTk/zJ1c7?=
 =?us-ascii?Q?3yGPQ35FsD8g1d8b6uk618/G76hKpkwYXNwrkBgy2YmQU+MaruwZm8fZswga?=
 =?us-ascii?Q?/6vm3JOgQzPcXn7hGa8QPRnXh+Ms8Uv+oYRUy3S9x96COg3wSSBNx+6XFF+i?=
 =?us-ascii?Q?ASNzOXi9upZ209SpbTRftUlceK28XVTEryTz/oNV+xYU2dS6uejMxmCaQ8f6?=
 =?us-ascii?Q?NBaP/F9OT8N9ohYpSz7SdHZXzXwaxdQCRHEEa/AbNvLhGcSkqD8bVvOUf66Q?=
 =?us-ascii?Q?zzy5mzbAcUhF68qAM/yzSjaQ/O5pWnbu1pZnSWF3Jp3JI81RIglLYk5et8ka?=
 =?us-ascii?Q?cRPkwNiBdVQAqaJQ0p7b1WnhgtKOs0a8dmrjG9l1mNYujx5tMI87XWvcynxA?=
 =?us-ascii?Q?HGO9lnEk/0tQXmi1PZ4AqAC2YVMfJTcnRAje5AEwTtZPRRwn8lsJxz6Txb7c?=
 =?us-ascii?Q?ctVIipPF9w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e361c40a-391e-4ca5-5cad-08df5c1e6d03
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:16:26.0447 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y0XZF+YOfkuRc/cSATyg9eOfIiIDbS6tsNi9AruUHX3kPWrZ7p7ynxpUH+6DC5DtozBoL2cV3PrVYnvCWDSazg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099
X-Mailman-Approved-At: Thu, 17 Dec 2026 18:26:26 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI state restoration may proceed even when a device is inaccessible.
Accessing the device in that state can cause additional errors,
including Downstream Port Containment (DPC), as observed during
MSI-X table restoration.

A PCI device may become inaccessible at any time for various reasons,
including surprise removal, power failure or DPC. Therefore, checking
device accessibility is inherently racy and can only be done on a
best-effort basis.

Reset and state restoration can fail independently. This series handles
the case for restoration failure, while leaving the reset part unchanged.

This patch series guards the restoration of PCI device state with
accessibility check and propagate the result so callers can decide
how to handle the situtiation by themselves.

The series is categorized in the following way:

Patch 1~2: Report inaccessible device and propagate the result
           to the caller of restoration operation.
Patch 3: Pass restoration result to reset_done() and modify
         the drivers without changing their behavior.
Patch 4~7: Modify the driver that will affect their original behavior
           due to inaccessible device.

Changelog:

v3 -> v4:
- Add checks at the beginning and end of pci_restore_state() to cover
  PCI state restoration to the best effort.
- Make pci_restore_state() return an integer to indicate the result of
  state restoration.
- Pass the restoration result to .reset_done() so driver can avoid
  accessing an inaccessible device, at the same time preserve the
  ability to perform cleanup required by .reset_prepare().
- Update all the drivers to pass the restoration result to .reset_done()
  and handle the inaccessible device situation by themselves if required.

v3:
https://lore.kernel.org/all/20261116065229.38194-1-icheng@nvidia.com/

Best regards,
Richard Cheng.


Richard Cheng (7):
  PCI: Report inaccessible devices during state restoration
  PCI: Propagate state restoration failures through function reset
  PCI: Pass state restoration result to reset_done() callbacks
  cxl/pci: Skip HDM decoder checks on PCI state restoration failure
  accel/ivpu: Skip hardware resume on PCI state restoration failure
  scsi: hisi_sas: Handle PCI state restoration failure after reset
  accel/qaic: Skip MHI restart on PCI state restoration failure

 .../accel/habanalabs/common/habanalabs_drv.c  |  2 +-
 drivers/accel/ivpu/ivpu_pm.c                  | 13 +++--
 drivers/accel/ivpu/ivpu_pm.h                  |  2 +-
 drivers/accel/qaic/qaic_drv.c                 | 11 ++--
 drivers/bus/mhi/host/pci_generic.c            |  2 +-
 drivers/crypto/hisilicon/qm.c                 |  2 +-
 drivers/crypto/intel/qat/qat_common/adf_aer.c |  2 +-
 drivers/cxl/pci.c                             |  5 +-
 drivers/dma/idxd/init.c                       |  2 +-
 drivers/media/pci/intel/ipu6/ipu6.c           |  2 +-
 drivers/net/ethernet/amd/pds_core/main.c      |  2 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   |  2 +-
 .../net/ethernet/hisilicon/hibmcge/hbg_err.c  |  2 +-
 .../net/ethernet/hisilicon/hns3/hns3_enet.c   |  2 +-
 drivers/net/ethernet/intel/fm10k/fm10k_pci.c  |  3 +-
 drivers/net/ethernet/intel/i40e/i40e_main.c   |  3 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |  3 +-
 drivers/net/ethernet/intel/igbvf/netdev.c     |  3 +-
 drivers/net/ethernet/mellanox/mlxsw/pci.c     |  2 +-
 .../ethernet/pensando/ionic/ionic_bus_pci.c   |  2 +-
 drivers/net/wireless/marvell/mwifiex/pcie.c   |  2 +-
 drivers/nvme/host/pci.c                       |  2 +-
 drivers/pci/pci.c                             | 53 +++++++++++++------
 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c        | 11 ++--
 drivers/scsi/qla2xxx/qla_os.c                 |  2 +-
 drivers/staging/media/ipu7/ipu7.c             |  2 +-
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    |  2 +-
 drivers/vfio/pci/mlx5/main.c                  |  2 +-
 drivers/vfio/pci/nvgrace-gpu/main.c           |  2 +-
 drivers/vfio/pci/pds/pci_drv.c                |  2 +-
 drivers/vfio/pci/qat/main.c                   |  2 +-
 drivers/vfio/pci/virtio/main.c                |  2 +-
 drivers/vfio/pci/xe/main.c                    |  2 +-
 drivers/virtio/virtio_pci_common.c            |  2 +-
 include/linux/hisi_acc_qm.h                   |  2 +-
 include/linux/pci.h                           |  6 +--
 36 files changed, 96 insertions(+), 67 deletions(-)

-- 
2.43.0

