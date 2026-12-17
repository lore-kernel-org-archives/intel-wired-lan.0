Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CDC606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pjY8gkcj;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dxwLN+0y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2AC2D60F6F;
	Thu, 17 Dec 2026 18:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HLBe8FqITUFc; Thu, 17 Dec 2026 18:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D01E60F8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531996;
	b=S+nzCwfeM3CJERNDVFLz3gfruc6VDNGUZtlShRclXgN1soMCtBAVil80BuW/aqU3NXDd
	 RxY2glutyJkicY7g0KcC4RcY/WJtsZW/K9F3UN/YVBufNFfbXui/kD+hdcPxhy1c0Wksf
	 uXapKANGSZ9ZJtmWt23c/eFIAuGbIGd28uQa6NHpgMQWL0XT8pW2TKmyLkpGoILlA6Rkx
	 hDu+qW9aNjHonLuKs+utsi8gVRVZCssXSC7V3VbBcnLPiqnKrPekTFSGsOC8GJeQNmh+d
	 b3+6ICD1wWVrc6wlquo9lJ2fk4KOKhbbuokBuFyn0zsueV5fzzFd3/2Mi6d1BTZ7GOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=AB2tUZ4wA7Xcy5SBYtX3sqtMszkvJ8F7UGXl2npH5X8=;
	b=jzEmT1aIiG56DpJJlfnSfRr/9PkIZJO2MM74FUr0zc8Gc3g4KUtnhV0HRj656VfS1LEo
	 fRiwNQiTRoaatPD1pJ3BFuNzpM/+9QnlJZphxGwZeUVNlmM7DTrz7a4Z5FCHH3b+ocfLI
	 BFSQOFTOZ7sq42CfGpkdLvAuKJ+K2pJv6+w7HV15mizXCRzAES6VMO+rrVDAxEMOh9/K1
	 P03ruWTQRh7rQ3ltzBW9OCzDulEPQZ+pK0Dqyrid+PxNPKJqM5vqwiInJLgECWWj3TayC
	 +pX71KTETpjcBF4bCc9UJS//Y9NngeGSbBqnY6dXm/oIfbKt7pJb6lAThsoDrvORErA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797531996;
	bh=AB2tUZ4wA7Xcy5SBYtX3sqtMszkvJ8F7UGXl2npH5X8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pjY8gkcjF+NYxWy2PGqtKZKuaxZqAwNpgl0fb626N/p1c9KRjghsTLYejwHTGG4aU
	 HEMv49p4a2/xS/xaNQtj5yi0d8vLq7hTHg5uKmOgntkrmx4EonC6SbbOSpj6aX/8WD
	 1alLDAjy5cU0fH3GwmyF6o8m5hOJWmU60C2MyxClH7jBhV6B6S8m5lmWWqPN8EW09U
	 wFSMF6r63neCD/tqAa7fI1mkMMyYJ7+QMdc/lMPoVAH6Viv6LpjWgvpf8dNQhFAM/X
	 3QfTUwgQuFeUc3siC4GxzTzh/GDlieqarV7py45ttfDPy3fD3E3jDLCBRuThuu4tsT
	 yOx3pAZdJuMew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D01E60F8C;
	Thu, 17 Dec 2026 18:26:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD50FD7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 92FF2820D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 28krV_Ehwi-7 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE9CF820C1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.93.196.53
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.93.196.53;
 helo=sa9pr02cu001.outbound.protection.outlook.com;
 envelope-from=icheng@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=dxwLN+0y
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013053.outbound.protection.outlook.com
 [40.93.196.53])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE9CF820C1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AB2tUZ4wA7Xcy5SBYtX3sqtMszkvJ8F7UGXl2npH5X8=;
 b=dxwLN+0yM2FqP8bhEP41JeiyybDXwOdcM/ooEYhdK0jiSvzT3NIRZYsXVxJmwmmMwV1PBCPIZyHX5/OhqJHtRs2DQ7xcn7yBXMFaClyrGG5EEGLfOHAjTizB6MBdREPPrSDuxGEoIIl3RsqMhRV24Xv+8D90Mv0x7TPWxMv4srcyoU4+NNCVkoU1wM8ca9dsNgwEHKmGlqJypeReJCDROurGu1N5cefEzZ0RBjq7bJzKo1SBcz1+FCjSrG1YCo8HxByLxoxQItDYrle6/VqEAAnyn1Slrm1dxks4QUUL1ausTyi0Rrk6giiYsYN9rpbzv7DlJ17A2OxFiTrsZy1WPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ5PPF28EF61683.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::98e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 17 Dec
 2026 10:23:33 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 10:23:33 +0000
Date: Thu, 17 Dec 2026 18:23:26 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Dan Carpenter <error27@gmail.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, 
 dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, 
 djbw@kernel.org, karol.wachowski@linux.intel.com, 
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, 
 James.Bottomley@hansenpartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, 
 ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
 linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
 linux-crypto@vger.kernel.org, 
 qat-linux@intel.com, dmaengine@vger.kernel.org, linux-media@vger.kernel.org, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-wireless@vger.kernel.org, 
 linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
 linux-staging@lists.linux.dev, 
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, 
 newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO3o_XlreeELoIN@MWDK4CY14F>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
 <ayO0ilvHXE2GxnY9@stanley.mountain>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayO0ilvHXE2GxnY9@stanley.mountain>
X-ClientProxiedBy: KL1PR02CA0028.apcprd02.prod.outlook.com
 (2603:1096:820:d::15) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|SJ5PPF28EF61683:EE_
X-MS-Office365-Filtering-Correlation-Id: 3230e6de-11e5-47c4-6f98-08df5c27cda3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|1800799024|366016|4143699003|11063799006|261026121527099003|261022075727099003|261022105027099003|261026140227099003|22082099003|18002099003|261028144727099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: b8S3Eub/5mUCH65zR8WuCXTMy+d+g/F+rzhrLh0Fpz7yFV6Z62gy79pBSFFQj65bB8/fwrpp2RV04ZzfKp0kayDP1rbRCjFY08jswkM90nZXCDloFbjf0G0NFLnXsxco7HH0JNksrP5h5i1aN5cu1+Itoq8OmaEJiqVaZLKZ20l1PXok/wmfha6S2/DOxbp3d2fTQ8OOYP3VkZhnr6ePX2o+gZEGL0pGNAYiCII/5gGcjg3BXWG+op1o0XqhOGhSqq715fhQZDAr4r5iz35fGuULP54Vz73lDbX1JCoKYh4IS1JWRlxq6OH3r7sLh0Jzw+ivgHIkO/nW2hXXqxjOUv7s6ntfOb8lskRJNJjl+ewl3wx6yk0bjY88fzlTaujLaxYiQAB29XYLtPkCbOGElzkVuHTMJr0z0PO3dB2lRONkxPAEFzKrtBzsLhXwKxQk0zPmdMffPt2vrJK5lJXDFZoPx4SZ4Wl7BLHDhyuK0sGgXdzLObnP6AmU/h+cSTbgt/83R/79V/nvhZirdJ/C779ZanHCOT2tBRy2C6qoCK6Wl2fbs57xarx7mlUqeGH7I5j6IlANyzQmAuw5IdwDFjFf1NPGt+HRawp9zhOq/d2pw5tKuI+ZmFv/sNbxwyorF9pWlFt/zwBoBGoG8AcTL5oKw0vx46wbuMOlDWMM+9Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?O8xDVyquSQjYGvwgez5MZevcoG39B2Y6t6FQ0x8lYSN0Kdu2LR6Q6mhTT4Fg?=
 =?us-ascii?Q?+CZ5G+Z2Z6YTMPSlP2sSCD7zUFW1ikULnQuavyJcFCzjcx3UvG3St8mv54n5?=
 =?us-ascii?Q?STpHde3xrrIpLXmr3EoIrFFLReddYCRz/whHELmhc0zMlSIuykdi2jFqqBVl?=
 =?us-ascii?Q?0uS+JXNF919IiKbjb303YLgmfsmqV0OJnIMORdlxRXO5QwSrLRHijEjp1aY+?=
 =?us-ascii?Q?4t5mgxcdREmwYS60mg9v6kDSTeNtkRB7DcgfB5Tjkb+xIEdC2k9ryDnJN1a/?=
 =?us-ascii?Q?ROQc2OWd5iEo4rYz+VaydSRmdp90RXkvl3hgv+B99BvJaPfztCnFwKh1ttoO?=
 =?us-ascii?Q?zmmDhEItpn2Bh3T/eQTpd7b1QvBndE4M61rz4I/O8w3wAQiutFRsknmXq0RN?=
 =?us-ascii?Q?1KzUa2sjnQ2xsuJdJWMc5TXX/c7PWFqqR14ThIWwR8D3iBOh1wB8/Jk6Srkh?=
 =?us-ascii?Q?I839ty0x8f4+IIFzBDpUGhFmigCln4NxhUYr7EFSMChKBLNSO/fjeOR8eK90?=
 =?us-ascii?Q?wgcYyawTd8CQhlX/c9NbuZ3lpFp+Zzv9cz2t3sdHHh/AknWdNF7HcyOjAviV?=
 =?us-ascii?Q?4CSK06D4tbPANwkdDlOmZzTwU0esK7Yo5YEs+w7gtpltoSWHmbXZA8F3n4Wn?=
 =?us-ascii?Q?mV/hHyD/8nsuSmHnnvwUNGwPtGz315QKjuE+hnfpHDbzS0UoDDPDNM0VVw43?=
 =?us-ascii?Q?YW1ufClmUsT4Wt9MrnTVR7piA94W+yQ16WGlkwfGADwqeXpju+Dc2y9TxBry?=
 =?us-ascii?Q?u0sJAGyOxthvNskZfLFeDB1pXkR0TihdLuyAH7X4bjEYIrTdIfBJiREwzgpV?=
 =?us-ascii?Q?t7kZhCg2MkIR4iks27amU6PCPqo291VujO3gFI3rpgvLU6QI5kf9tddfcH01?=
 =?us-ascii?Q?Rvm72QJH0os6EvmvFiKe1dJ4O9kdhdR86+fP7u+FijOdfKX472ipZmxLftqg?=
 =?us-ascii?Q?46v8u+xYfeNPWw1ItsMLuJQQkEi/kChRn9Dt7kjZWAP3IZZP1ziHHZ0GIDxa?=
 =?us-ascii?Q?XpqkIuhhT0vh2tJ4RBKtBwU1DrKzhSUZPPjJZAdbr8Y4GFaJxZMvUZi0U/Yz?=
 =?us-ascii?Q?62qbvno01WDzJnc5cqBjOLCtwbt/G7n6sMmTRuRZTKM6Z6grP9bzfaNhcux7?=
 =?us-ascii?Q?hNcIx8Qug8z/kSfocZV4Ssf4AcVZC2cKY2G8FHWSPBkStXfOequTj5ONQmc2?=
 =?us-ascii?Q?TbWafTbNPwefucQZb4aGeiyf/TC8sBYUOPX+fcx2+D9rYwo6kXUKt5chhHW/?=
 =?us-ascii?Q?wRVCurlPwkjR80qvSd+r6CmtAgJ9Ihc6V0/cx8nTdzIfSlvEFVbyKtduEmAI?=
 =?us-ascii?Q?M6HiHzJS2E18wJBmAybQr8kaWA5OAEePAjWHso5ypzQzGsClg7SV3osWcnsH?=
 =?us-ascii?Q?1QSY923Ph2OYULcKJXP8nnNe4rWzwvuAdco1gl8bxYX8hsls4p19hXkWY5os?=
 =?us-ascii?Q?buWQ/0dllTLxmuza8eQJzYmANP3t8/q4bKHy4IUAV0Xkikk2gLCNLjIR6OWO?=
 =?us-ascii?Q?Lo19ZP3fJwiX/hNnav1yr/tchN0knro95dwvukxHDMoqoUkr+W0gE6jeSNfT?=
 =?us-ascii?Q?7npY87C5XaeQTMJbH+hN5wUmYBk8FeDttPM5wTwu8LuNLOVlz8u7dwdZ36/q?=
 =?us-ascii?Q?UcLqosiTSqV6wFEkcqFu1jw2/OSFpSzQFjoBbMExHWaMHkP4AO621cNdcx6Q?=
 =?us-ascii?Q?tNuQf33PBO1OO2vsnXNfcd4NsOrEyP99QC82ge+gMFWZ4hpKGR1uRLwe+ZeO?=
 =?us-ascii?Q?TK5sBcD33Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3230e6de-11e5-47c4-6f98-08df5c27cda3
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:23:33.6354 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FO1Rd6jk/LTzdFKep9kgOv9KprTeSwyXKWTIXmhwfciEDmGhBg9lne0kkCIwo7W1mXwka6+yTbTgR+qRiFNymA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF28EF61683
X-Mailman-Approved-At: Thu, 17 Dec 2026 18:26:27 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:08:10PM +0800, Dan Carpenter wrote:
> On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> > A successful reset does not guarantee successful state restoration.
> > Currently, PCI function reset interfaces return only the reset result
> > and may report success even when state restoration fails.
> > 
> > Return the restoration error if the reset succeeded.
> > Preserve reset error even both operation fail.
> 
> It's unclear what the motivation is for this.  Is this part of an
> incoming feature or does it fix a bug for users or is it just a
> correctness issue that doesn't have a known effect for runtime?
> 
> I'm all in favour of correctness fixes, but the commit message
> should be a bit more clear.
> 
> regards,
> dan carpenter
>

Hi Dan,

Thanks for the review,

This was originally intend to fix a bug during my local testing.
I've addressed it explicitly in v1 [1] , throughout the iteration
I found the issue is more generic so I didn't bring it up.

I'll make sure to mention the original bug and motivation in the next
version.

[1]:
https://lore.kernel.org/all/20260929020405.9724-1-icheng@nvidia.com/

Best regards,
Richard Cheng.
 
