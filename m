Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B6F606A32F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 18:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LVcNSPGr;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LfFJotXt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B354A80CCE;
	Tue,  8 Dec 2026 18:48:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kVhKbm2R6tB4; Tue,  8 Dec 2026 18:48:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C61280D3C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796755738;
	b=IPYyqsbsU8wdlqll2a2hLfnbTyUJHqAGyo8tt5jm183gmAH0IXLc4NZ9V7gJ14XSDYcP
	 66SWFoe5Ps6Sl8yfm+ZzjfmW9YJThtHwsfrTlxMdhMHUt0VYeskHX1RV2iwX5jInt/3t1
	 kRcjt0Ji4Hg3tXeZW/Ndho91AkRFklmg3QziJ2lJ2/RXbQ166ZICUo/GwW9sIyw/gcLn+
	 kcx7jXVTv0CfZdbdsthRsrn9hSq7DB8rQogTNUl2hoXDseaW0VxvQ/GPBJ5GncEHOWMw/
	 Trp5aAfOE/Pd9zPD2sKqQCQbDXuntfIA/8rJ8HTN03pogNWB9tRLEC0r82onB4ZwZFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796755738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=daGwV/75SxTa9TsDR4Qgpimpk0PlN4wSNIQNOmgYAfQ=;
	b=KTQwuIOqfq3FoyG0S5Zh+NSP3VZUpfXpEvsetO8wrf2Q5xUluF9WEHz4gFeAsLE8tQww
	 dk8M7+grmiKG0TnizU2LmvkamY6aVaUozf0TXK4//3pd5T+QcOb0vqigvJcMdxKLHdp/U
	 b5ZH4z+mKE/qGtxn3+g5ScSwEc6PzCKhavjYK++C6YiM4TxHLegQbMREmXvc/TXR/JvGc
	 Gn6+LbV9a9IhXuB6O7VNM8ATZR6bZ7FdA/26QbgVPydKJ5j+G5fhYf/GICEsMx35Z7XIF
	 lD5a1IGC5NGd/103NAt1AkToCcAHgDlwJq6loaSk1G+X70kEuMB1m2lzLEjdzrqBU7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796755738;
	bh=daGwV/75SxTa9TsDR4Qgpimpk0PlN4wSNIQNOmgYAfQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LVcNSPGr1EKdzzcR3akizmAIkjvaG4yOm49lnuqhxdlOvuP4jWOxYE/nMvO3Jj0t/
	 vqwyXB8x/y9DBXLPkJ4wup0udzvhOaS8jhpQyW/bYIkuOfLUiLaWSwhejuobxbZLkK
	 RkmIrmfYtTOX4pnKDFaEE7JEh2x0nam7O1j7sk4TqEZuD43Qx2bvrY2yjk8z9bzItn
	 dxedZxHnooIBZAjBPpo1gILCX9h5ZP9R3Bx8xtmo9QEwctnplOXgb0RAo1pVr8ASM5
	 a8eJhL1C2YdKw9YlGfQViliR9rk7QiIcocEodPbmGEyjK0Jg47EP7GrZWvFRc87G3U
	 IXYWWEu3FWhrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C61280D3C;
	Tue,  8 Dec 2026 18:48:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BC7731BF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:48:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A1D6C405BA
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:48:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zQtxSUIMN5V9 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 18:48:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6D677405AB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.93.195.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.93.195.71;
 helo=sn4pr2101cu001.outbound.protection.outlook.com;
 envelope-from=dtatulea@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=LfFJotXt
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012071.outbound.protection.outlook.com
 [40.93.195.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6D677405AB
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=daGwV/75SxTa9TsDR4Qgpimpk0PlN4wSNIQNOmgYAfQ=;
 b=LfFJotXtTjAJt8k7p47wo9FmpRCgd+1NtMz78ACY55Q1byMirclu8xk7EFOIpPNa8DSEVA6tygnME8+kRORH2EC7eobwQOU392qCJXTtdnDrIZBChDlYCprcMQGB9m1WznLTAePsMoRe3Xytgo/nTmnjZWz8D8VOH6phih34TqdsKzUa7YmhS0cLUMht32YhG1d40BcMsmyBGRoXLfdcc/fYe04e2egYojaW/vU9m+9HrrfNyTk9FntS3bIel3Eqxxt7f0K2Bf+eOpeCubAuBAeGIQ4zeOPAVk39abbwKtytD8icOK5wLsG6mX2fOX4KAxMbFo6S+8nr04GrgLhB5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by CH3PR12MB7689.namprd12.prod.outlook.com
 (2603:10b6:610:14d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 18:48:43 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 18:48:43 +0000
Message-ID: <da1c003e-2db6-40ae-98d3-7524ed48e5a8@nvidia.com>
Date: Tue, 8 Dec 2026 19:48:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5 4/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org,
 =?UTF-8?Q?Cl=C3=A9ment_Lecigne?= <clecigne@google.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>, Michal Kubiak <michal.kubiak@intel.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-5-bjorn@kernel.org>
 <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
 <877bhjx2hx.fsf@all.your.base.are.belong.to.us>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <877bhjx2hx.fsf@all.your.base.are.belong.to.us>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0337.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::14) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|CH3PR12MB7689:EE_
X-MS-Office365-Filtering-Correlation-Id: 344366f5-b744-4d03-3d99-08df555be1f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|366016|1800799024|23010399003|376014|921020|261022105027099003|10067099003|56012099006|261102123227099003|261009223027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: p8Hz1VgeYbNsxYPe/t9n4olxsJuGhEk6VqlGNoIFEbPOCyXvFaDYvMTPhGsTpGnYgbDUPQbf2Un9DQDhOoVqtqX+6KbYnTC1LIzy499cRO9ocd4SN0aL11M34laGF9N8ZBWkzAjWLruwlMYeRacEXBlfgzRzVrm2QVScOPADBS4h4kSfLGInMzob01h3L7wBRW6W/4mWFbMekYCtbAmFNspichgbm4vLf5vGy4YtzXbiz0V8CGeTKyuShRY/WD7HEHrfJiVLS1ecJulR9DoW47thVd6CJdZac8ongu/WYOQpy0DkqStma95W4IQEQ8TVuS6WdsxNfWTXW+BgJMU+YowNPa2teUFZztK8bRdk/TbhjIIZk+9SaUBV+xx8LcQkE+dmzPL4kI898gQu2EpYl63ImXzR4As+fjsf6n2ajj4rLPwTWizYulYMnyI/1ygGfaRSAm8qDP+u2I5JYHO+njHCHdma5/XiAQNUzCm97WFbFPDDSs8EKYm3bY2SRCYEXOQVYYoK3ie3Gg/usm8j61KsLMx4Dp8+vaDf5dUWicdq1hQgVPDY9KUq9pOmCXAnSpmrWasL4eVFI5RO3/BLb923tBZHcB2FYdP/5Qgnfmu+HdTiVxly8fNrtbxXlyD1eVD91B3AU+d0XDAchpBMUo8oi68+nvhM81JGLtOapSF/a2nV+YnkE2+MtdBeDTIB5+6I1GusudjqHKkVrjmyxw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999248.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(376014)(921020)(261022105027099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cFlKSkVseDdnKy84TWFYbVpXbkI0eXgwUlV5OExSZkJrQjhjMXMwTFhaS2Ra?=
 =?utf-8?B?UXlmaWk2WTUrbGtIRFYyeHBjcElhN3RMVUszdzBSRkY0SkxlbXVjWHF1aHBG?=
 =?utf-8?B?NDFYdG9YSVJ0T1ZrcHBMMFZOOEQvZEVyaTlVMTk1TkVETGs1cGI2MUVtVHpM?=
 =?utf-8?B?MWUrUnljbzZtcjE3L0M4YTFDTXRHM004bSswd0lZYzlTRHMwWTN3eWpTdzZh?=
 =?utf-8?B?cDg2WVBHT29ZU2RGdmI1V0g0VWFjYVI2SGFaM0hldDhNcE9BU3hKS0hNU2Mv?=
 =?utf-8?B?ZE1yL0RkUEFTWGxkWmpOTG5ITTV1cFV0dWl5Yk9iK05DaVI0Q3MvMS84TWlI?=
 =?utf-8?B?UUczOGtrbEtJNGM1RmNKTGVvRUZXamR5UkIrT3NJK0ZFdURCVGpET3RFR0NG?=
 =?utf-8?B?Y01zWFh3OHl4a0dSaitSMUl1WjFWeEV0Y0k2bVFBSjArZWRuWW5RZ2hFOGF3?=
 =?utf-8?B?RlJsNVk3RUxEVW1LQmNOSWFsOFVEenBSdGNFU3hkaFZDeXBVMmUwcHBpN3I4?=
 =?utf-8?B?RFZjdnJ3QUpVM1V5eVc3cUxHRHV1SnpqaXFzb25CQSt5Q05MMno1WHV3cG5v?=
 =?utf-8?B?Si9kL3JRbGlDTHpCNFRUOHZYVWlPY3ZDcWNjdmZ3Sk1kMHNzMnppM0x3dVBo?=
 =?utf-8?B?a2Z6dVRnYSt3Nm1BOWVkWVY2NmE3UkZSaVBQclJiTDAyWW9mcU1oVDZEdG96?=
 =?utf-8?B?WE8wTWcyRUx0VmdzMWtRQ3FNa2ZLVVNjY1RFV0V5cGF0MjBTRUVhaVFVNlR3?=
 =?utf-8?B?REFsc0RVMkFObEN4VU1EQjJYQkdaZ1I0cERvTXQ5YVNGQWxhOHNUZ3ZoZEJX?=
 =?utf-8?B?MWxVYWZiUzFHb09mcEZWazhnN04wcHBGdFBaOHZtekdhRURseE9aUndIemJq?=
 =?utf-8?B?ZVgwTDd5bjVLa3h4cHY1RjVPQjkrajB3VzV1cjRZLzhQL0hGL253Z1RyKzM1?=
 =?utf-8?B?QnpnNnVTYjJzQmZVUVpucUZmMnJVQTFmenpJV0RpbWI0RWlzaW05VzhuM1I0?=
 =?utf-8?B?RlZBTWQxb0JhQlpxcVk2cHZYSGZiR1pPaHhQanVqTzJhT1pDeUZwcmZWMG1t?=
 =?utf-8?B?dUdqenRsaURLMWk3M2FiREh5b2JrVFUwRFVuRE9HY3hEWGw3cG5haTU3MHFk?=
 =?utf-8?B?dGY0c2lWUG9WZUtNS3NjWEF5UFl6cEVPbnJUa1lLTktMWnJQUHE5d3NvR0tw?=
 =?utf-8?B?ZXgyVGRkVWxzUWxmMXJodnZaOVVia1FFYzRNT3UrWEgzNjllSXNad0hValo3?=
 =?utf-8?B?M0pRaVN6U1I2aUtVSGZGaExHNFJtOXFGUE5hZDN6WmFVT0xWT054MTEwYkhC?=
 =?utf-8?B?RUowMndkVGlDRnhhYUlPRkhHVlV5cGl3eGloMS9CTjR4NnZrK3BNTHgzVmtF?=
 =?utf-8?B?elJZSjB6WkdaSHBib3F4UnlVTVorQWRqb1k5STRHdzZieVpoL1AvRzdkVFM3?=
 =?utf-8?B?UkM2UDNrNEhwOWdlK2l1QktQMHlndWluNnFsSlVMTlpHTDUxNWVnZDNFU3Ft?=
 =?utf-8?B?UUViRmdreGhiYUtFdzFUUHhTdzljODg1UnVqVWJyMzUrT3pxc3ZaSFBsbStJ?=
 =?utf-8?B?bUlqalVONktPbDMxQnNIOHBCMkNyd1ZFMk9lbFZCSStCcEhPNUtxdWhhcWlr?=
 =?utf-8?B?NzJMZEpCSEVjZzVuOExKZzlLelZFNWs3YnZFeW1hUGRWc3V0U1VVTnMvSGl5?=
 =?utf-8?B?dnY3d1A5MWJjL2lzM2RpT2RsR1AybHJFZ0UyeitTUGI4SzBrdlo1eElUOHlK?=
 =?utf-8?B?WjdvbE1nc2d4S2NsajZ2QnRKM2lESmF2eTVUUHowSi9PNUUzOUhpZmlNb1pk?=
 =?utf-8?B?TzJlZDF1amc3RThTMlZNUEU0Q3FvRE9IZXV4QUl4YjlST0NwY0Z4RXJEMkFU?=
 =?utf-8?B?bzB6ZGYzL20ybTNFdjBQNEFFdWNHVjhKSnNPdUdnMFZYbG42ODVQZHZtZCtu?=
 =?utf-8?B?VWZoNzJrUG5zRXVWUHp1YkJyUmVvY3NaR3R3cGN4em14N1ZMb0llMm5vWE1I?=
 =?utf-8?B?bVMwclkzNW93dHIwUDM1WVdzb05JWnZKam0xTlZLaHJ3M3Y3SU5uZm9JZFBE?=
 =?utf-8?B?OTV4d0xvdGJLVUJSWjBsL3VZM0ZJejZtSUhPVS81RDBEZ3FRSjAvSXdwU3E4?=
 =?utf-8?B?WGRWb0YxZWNtckdDY1dWRVVpVmRqdU5KdjM4S2VKT21Lck8rcHNhb2g1ZDhM?=
 =?utf-8?B?YjFvdjA0MXJ1cllsSm1xMEhadGV6aHV1eTVEZURDUUNVSktVemdiSmZHdkow?=
 =?utf-8?B?MkNiVjRwbUkyc2cyWGtMRkhlaHhWYXVIbTAzRXh2UnkvK1dzL0diQTl1aDF6?=
 =?utf-8?B?WDlzKzJDdGcxeTRjTEFna0RLRnpPVjJZZ2xDSFdyWDdOeWpQQ2kydz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 344366f5-b744-4d03-3d99-08df555be1f4
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:48:43.2059 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4aQ9L3IadnullTjaDo8ty4H50TTXBmBTOk5uFfQH1r0+elIgWw9ohYw3bDnwTM7n6Xee5dHAEIJAX/oxdst4xA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7689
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.26 15:37, Björn Töpel wrote:
> Dragos Tatulea <dtatulea@nvidia.com> writes:
> 
>> On 07.12.26 11:35, Björn Töpel wrote:
>>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>>> index 07231adfb5f8..052402766988 100644
>>> --- a/include/net/xdp.h
>>> +++ b/include/net/xdp.h
>>> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
>>>  
>>>  /* Reserve memory area at end-of data area.
>>>   *
>>> - * This macro reserves tailroom in the XDP buffer by limiting the
>>> - * XDP/BPF data access to data_hard_end.  Notice same area (and size)
>>> - * is used for XDP_PASS, when constructing the SKB via build_skb().
>>> + * This reserves tailroom in the XDP buffer by limiting the XDP/BPF data
>>> + * access to data_hard_end.  Notice same area (and size) is used for
>>> + * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
>>> + * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve none.
>>>   */
>>> -#define xdp_data_hard_end(xdp)				\
>>> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
>>> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
>>> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff *xdp)
>>> +{
>>> +	u32 tailroom = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>>> +
>>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>>> +		tailroom = 0;
>>> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
>>> +}
>>>  
>>>  static inline struct skb_shared_info *
>>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>>  {
>>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
>> Future improvement suggestion for CONFIG_DEBUG_NET: track the xdp_buf
>> owner in __xdp_buff_add_frag() and check it here against xdp. To catch
>> places that assume that sinfo is not shared. Does it make sense?
> 
> It does, and sounds useful -- the pool builds one packet at a time, so a
> check like that would catch a user that keeps the shared info of an
> older buffer, right? I'll look at it for net-next.
> 
Thanks!

> [...]
> 
>>> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
>>> index 5ec092f7cb6f..28bdc63551bf 100644
>>> --- a/net/xdp/xsk_buff_pool.c
>>> +++ b/net/xdp/xsk_buff_pool.c
>>> @@ -229,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>>>  		segs = 1;
>>>  	}
>>>  
>>> -	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
>>> -	 * set yet at this point; we are before getting down to driver
>>> -	 */
>>> -	frame_size = __xsk_pool_get_rx_frame_size(pool) -
>>> -		     xsk_pool_get_tailroom(mbuf);
>>> -	frame_size = ALIGN_DOWN(frame_size, 128);
>>> +	frame_size = xsk_pool_get_rx_frame_size(pool);
>>>  
>> I like the cleanup. But is this appropriate for a fix?
> 
> Hmm! I can respin with only the move of the shared info, and keep the
> tailroom of multi-buffer pools and the headroom limit as they are.
> Giving the device the whole chunk, and this cleanup, would then go to
> net-next once the fix is in.
> 
> Would you prefer that, or is it fine as is?
> I think it is better to keep the fix small.

Thanks,
Dragos
