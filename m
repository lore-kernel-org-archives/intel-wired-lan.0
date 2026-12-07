Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9284F606A321
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 13:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ie/BZqVf;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JL7A0iKy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 650BE80C0D;
	Mon,  7 Dec 2026 13:54:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V617oRoWutyv; Mon,  7 Dec 2026 13:54:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F0E480C95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796651688;
	b=WLvO02M9ohDpGChUTXLS92V7kGpx2I0tRqcXNZb6iTis6a+aA5tMpo9ZILrwUGtxJxws
	 jSp7NvNFhfSi2zLTXaJKx8PIa4+Q00VS757jv81DEoXAAT5yz5UmOUhSgc3RJMikNllIT
	 jvsiCxlYCfr2c+TXu5yGvoOlKwb2Xq5TrzszBnB4/myvHSKegaIVxOhUqwJmncNQYBy3K
	 LFtoHhpQ6dYQrA7MOos7Z0nwWnd7IGrKkMgacTWrEz06xxuvv3t4e7Lp9kLz9WDe8k/8Z
	 rYlyqAq9pqrqV2GR+7IdRvhXrZj5yRD4R+wEH5cY/qBdGGIrFx2mwctBY5UPZY/QQjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796651688;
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
	bh=fPMHRBbxRyZfFLPkb9Xfxig4sh7u30jHot51DUdfnKQ=;
	b=p+JZQCiOkDJjKSuaLE41a+E7hwHzVrkz4uKOFlIDpUWQflxPkS+5xE/pKPY/cJEZlzy6
	 1xx/v5hngqYbohpktXwFdc0kN9cpibeaJFQBlLPlvBURn8T3BxdZMp2jWwGwbhZi8+X5j
	 CsumdOKMSt1yKgeTS3kXoEOE6rD4ceMN4Y5c906OIfChF6cdfhj+T3A4gZr52eAmBv6Jv
	 MkvXLW1WnSrSSAZYMnCp/DY18kCMESb5Bjsgbn4gSfZQJK8V4TOYoC6+w3jNP+8cMU+3w
	 RlI0aEb/UR9lAirCk3I5WDth+zWJjJ9JBedggoB2VYlMiXtJRSKxNZIkiIJvuU7W/mQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796651688;
	bh=fPMHRBbxRyZfFLPkb9Xfxig4sh7u30jHot51DUdfnKQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ie/BZqVfG6OqSVLt8IMMKuqQTtetNNECxbaTX22dlcoVvWd6REqYieLWmemYk3Sjx
	 0Z0VxELFCVks7igbPLYcdZpbRAEwEXjJMDouJR+JWcwO0zkyev2E8Z4T6WdgwVyvFx
	 GvsLPqat+uF6hC4RFPRPVJRD3lbda95XeRQmWDVsDBOTrZEWslqiX9e4XuV3MOzmIY
	 MwYk2a2eN7jFiws8hGTr3Mp5LjWQ0GgpZE0V21vsEkNs1mQscZ0RG+2Uf+o68jcHdf
	 bnLKBpgwBdkherasiQESbD7M+DZb8iB3ElcHXHwf9sNO4t2OCkS8duzaebWBtYsYZa
	 PAek8NBNfhCxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F0E480C95;
	Mon,  7 Dec 2026 13:54:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00BAA2A8
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 13:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DAB604010C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 13:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xUZui5uS4sqs for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 13:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7507940085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.93.194.64
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.93.194.64;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=dtatulea@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=JL7A0iKy
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011064.outbound.protection.outlook.com
 [40.93.194.64])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7507940085
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 13:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fPMHRBbxRyZfFLPkb9Xfxig4sh7u30jHot51DUdfnKQ=;
 b=JL7A0iKywaW3S0Oi+iakrZ0ZExws4bgBW91KhI/mnvdgCI8gQABaCNQGFsUG7KUxiJHiu/+aos4nry28/IrQ8zfuaFd4AGuYxEdoK0jypIAlSag6pa+nivOsdRWjejTIXbTBw298V8ecHdxhS5SzabFDUH5xFKRLoMafREjXWdEt8sxG/tYqVn2CkndZgx4XyW167c/WhCw6/oDZydOuJSmMx02KNq8Ga2fQydxdeoLQCzghBiCCFmQzmjE5dv5f9jer4erja/aYP/MwUrwGTHPjhhQdgJZmHJn4tA0XbTNWRRrODS4J+9Jce/4ZZl33ZCI73O/ebYPlPf62YZFXSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by DS7PR12MB5886.namprd12.prod.outlook.com
 (2603:10b6:8:79::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:54:18 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:54:18 +0000
Message-ID: <f9d822fa-cdd9-4838-9063-f4979c86a566@nvidia.com>
Date: Mon, 7 Dec 2026 14:54:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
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
 <20261207103558.3530745-3-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261207103558.3530745-3-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::12) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|DS7PR12MB5886:EE_
X-MS-Office365-Filtering-Correlation-Id: 832b2ec1-2d1b-4166-97a3-08df546996a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|5023799004|4143699003|11063799006|261009223027099003|10067099003|921020|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: XgwlJGB+ILEvk+PjeKS0aimvPl6G3wC7RFkVTIH78lmT9cOFrxSNhM0KHPxo7QLgampMrS9+0XZEClRlSPavAD01/WY03JcmH8vCKgtWmYo1QgPafzHglKKZXok1vcGzpWJBtdmJ51TpUHovGv48J3QWFyiRkAeTwOVgBSlqTZeS5u82PxUrJqv11Fp5NNb2TtyO14rEs7D3JV3UTiexVKeKILBI9ZkWd4sdG5PnPznZTDfwlxv02uUJCtcxf1M5lLeKQee8Ue4NYuvsHWwSRIRHc0BARfsz1cg6HB8jMPSJmsPmGWVrdvb1W9Nav54Tv539njSjIdESbyU6IKOOcKhW9XxbjzGYGlBPYETO92pJrVcIO5Lwpr1yhLrMGTgKiUO6IjcLRoeCYXRmxqDk4nCPeoaV6dB/n9PTdmQv3KyVGjVBXLSIaDk+xuVusAYZxpty9sn5uZD+RP7L5kfn9veV/iLNXa735sNnzV7ocBtlIMhhZEKyxrQRsSUp+GmrmJ0EzCgiuNGtIfYkyrqkja7jMx6f9aYKR6sIg+6Os/hfLcxTA30ZJqFyVyYWm6Dm6tyRE8HlBvSqUjI2KWS3zVcTLJ5Oqf71tLaTcaBydGEJD2yH8SespusLJWrqV8KyeY5EztIGOhuHz6+woNihedSmW/NhjP3rDFKTzNHU4cNv0K3S1rOOWpw0c53SkPUl3ZzMvdWsViuDcTcQ1b4gdA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999248.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(5023799004)(4143699003)(11063799006)(261009223027099003)(10067099003)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VHlwVDdJT0FEUlpremVRQ1VwNnZlVy9IU1h2VkZQNU1QZzJGaEw0MkFkZ1Fq?=
 =?utf-8?B?SUh0dTV0VHJDWFkxZHRSWmhLVUM5ZGNyQ0daL29peGdmMklFL2M0cnBuakpH?=
 =?utf-8?B?VXhiUzcya0RZL1BBZlFQSXFpRUk4bDJnLzYyeDlPTGdkbmxvcENmNHF1SHdn?=
 =?utf-8?B?a1d0V20yMHFZMXh5aExDZTEyd3Vyd3hNQTEzaGYzMkhWZnhKbHZqeE5oNWNE?=
 =?utf-8?B?QXVGOS95YUxsRTlkc3dubE9jeHJSNDJ5R0UrM1pROFprM2dDZHV6Y1YwWTBq?=
 =?utf-8?B?MnVwYUFFSXNIb2t4NDl6ZEFVWEF3TDZhUDZ6cjBqMzFuM2lvZnRYUUkrYXA4?=
 =?utf-8?B?cHZldWZiSEhUQkVzY2gwNUxFSjRXcHh5R003cWUxdzhiQTBVd1gzc29UbWRv?=
 =?utf-8?B?dXFwMUlnWUgrbGFCSnBXYk5hOTRYZW5UeWtIZlBqRW5nc2hSWlhNR2p4YXFP?=
 =?utf-8?B?dUlLN2JXclF2UnVvSk9iVDFMTXBmaGU0VGlMaXpsNi8xdThQUGFERFM1YWQw?=
 =?utf-8?B?QStFVWh5RGxIV3YyeEJrUnd2eHpFeGRqdU5qVE1zOGJSSkhZa2VudzJFT0Q3?=
 =?utf-8?B?ejdkbW1ESWRzcmN6OHI4THBTNStZVTlIbUdvcENpZ0xkMkF4UUE1MldWaDBY?=
 =?utf-8?B?YURtNDFzbDIvbHh2UHJSVllQbzYxd3oydG9MSldrT3FlQitSUUllL0phbzlW?=
 =?utf-8?B?OW9aa05kTGsvVVYyTG90WGJ2UnFBOXFQL1k3RkViYlFUSjAwbTVWWTVaR25p?=
 =?utf-8?B?cmVPRXdHTzRjRVRsd0dZRjhyZVN3SEs5WjlBL2JLU3ZMUm9kc3FYT0NMeGQ5?=
 =?utf-8?B?cTFFVDB5TFNLd0o4cWltNGJTYkJsR3E1aWIzcGxaWFVYdzJPZW1sMzNIaDZk?=
 =?utf-8?B?SDVuMTlwc3hxSHlDM3VvbVlkRTJwNGsweThUb0hTa0VHMjIyNFVDNXRPQisr?=
 =?utf-8?B?VFNCbmpTZTZrb0NHaG42NXlMWTdDdzh6UGVWOVNnb04zL1NBMXRkWE1ZMURr?=
 =?utf-8?B?WlFpSUVFS0oyYjFTNmtGb0k4SFhwMmRrTWtMa0dzK3VmeE0rTWNOTTIvVHZn?=
 =?utf-8?B?YjJ1d0Z4WXRkcmUrRkdFMlRsbDR1Z3NXWmlHVFovbS80WVZsRkxnbmttTzVF?=
 =?utf-8?B?bk14bVZPUU5abXZycEpkTCtWOHZTb2JyR2ZUbkVrZUNXYjVtdDNtRnBsS1o0?=
 =?utf-8?B?Vnd4eVAvNmwycjlTLzl6aFp6VW5oWW5LaWVvNkhtK000NXNybXJja1NEc3J6?=
 =?utf-8?B?R3M2YjZ0cWZlMFd6ZkhlaThXMlN1OFovOE8zOUcwOTdDRXBBUzcwTThDR0c1?=
 =?utf-8?B?WHFjOEpZV3RoYmRqQVZvZkpwVDFHS0hOanEvdWFkZEZFNHRycCtPcTVMVVJQ?=
 =?utf-8?B?LzJVN0dqUFpYVUlIeDB2QnpJSE03SFY5aFYreFJBRXc5YmdMa0pmaFVIUGVx?=
 =?utf-8?B?by92RUk5Unl1RzB4aGtVbWljODRUUmhhbFZxOVNOR05OaGlJUEpQK01oSWp3?=
 =?utf-8?B?bmU2VXN5MzBzQ2pGd3VWbnJoTjlQQkFHYm5ZbVJpMnRtWmdvQkk2Y2dOMDZu?=
 =?utf-8?B?VHBLWEliVGRwYmZMWjdkSDlpVnFyRU1ydHlXMGsvK3drN2x6b1EvWnNYS3Vh?=
 =?utf-8?B?dDVZRGhiWENqdXlpRzlNMk1tc1h4Y3VubmN5R3NDYzJBS3lEMXBUT0x3bENL?=
 =?utf-8?B?MWUzNTZSbmJuZTc5K1FZNDFqMWlOaHh6bDNxY1g2QjJyVkpTRGpVUTY3WGJu?=
 =?utf-8?B?UEo5WHUvL2FmNlRoYVFsTlBoMmUwUCtlc3lRa0ZCdlk4ODVkZHUxQ3dsSG9i?=
 =?utf-8?B?SFZ2aXBEYmFoTnMvYmo0azBqVmFvdDFKeXpORGVxS2hlSnczTlJUL2pOZWs2?=
 =?utf-8?B?QWFuTWRDRnJ5TnZMQ3owYnZTc0lyd2tPd3VxL0JseExkNlFhMnYrUng4dVJh?=
 =?utf-8?B?YmwxcC94cDkzVFZodEcvYWIyOHMvY2VJeXl0cmE0YTYvZWxMQkJZTUpCWHZ3?=
 =?utf-8?B?RjJMaVRRZVd3VHN1bHZoeE13REZYZVhRRS9KZTd3MmdJL2E1YW9xbEZ4WTE5?=
 =?utf-8?B?ZDJCVWlUbm1VYzFrOTRKKzM3UThZejFyYWZ4UjRHZHl2d3FEak1pQ3JmQjAx?=
 =?utf-8?B?Z3M4eTV3ZkZ1blRHaEo3ODlyRWxsZmVRS1ltU0I2Zjd3OFJUYm9ZWG1CVU5O?=
 =?utf-8?B?YnhLUXd6QTBPU2hDOWdKdkY3R3Q3b2hiUjQ0TlNaVWFndFFxdGt3Rm9MYll2?=
 =?utf-8?B?WEpwOUlQcThsWS9oVjZ3elFxT05hTFhQOXBGY2FpZlRRUVRnQmFEUXllK29J?=
 =?utf-8?B?ZnVRa1hIN01iUURHSXBQUlNWU1VkbXNIU1NQS2wzcWQ4NlRsb3RqZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 832b2ec1-2d1b-4166-97a3-08df546996a6
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:54:18.7353 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fO8zfRfm7O5/dls7puyISFRXQx3gClB1MAhAo2FMqKQz67CkgmIJt2OsxBvIjOitZh77YEjGaM9JcENE/2GoNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5886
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.26 11:35, Björn Töpel wrote:
> xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
> buffer, with the skb shared info at its end. Only multi-buffer pools
> reserve tailroom, so a device may fill a single-buffer XSk frame to its
> end. Packet data then overwrites the whole shared info of the new skb,
> 320 bytes on x86_64, its flags, frag list and destructor_arg included.
> With 2K chunks, no UMEM headroom and the default MTU, a 1514 byte frame
> that XDP passes on ice, idpf or gve needs 256 + 1514 + 320 = 2090 bytes
> and gets 2048, and the sender controls the first 48 bytes. The last
> patch of this series lets multi-buffer pools and bpf_xdp_adjust_tail()
> reach the end of the frame as well.
> 
> The copies of the head and the fragments also round the length up to
> 16 bytes, and read and write past the data, with 4K chunks past the
> end of the page.
> 
> Size the head from the data, and copy the exact length. Heads larger
> than a page come from kmalloc, not the page pool.
> 
> Found again by an AI code review agent, and the 2K case by reading the
> code. Reproduced out of tree, with a test module and the AF_XDP
> page-pool RFC on fbnic in QEMU.
> 
> Reported-by: Clément Lecigne <clecigne@google.com>
> Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/
> Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
> Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  net/core/xdp.c | 40 ++++++++++++++++++++++++++++------------
>  1 file changed, 28 insertions(+), 12 deletions(-)
> 

Acked-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
