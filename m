Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0556606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 22:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=y4DO4fPW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W8EZN0qd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8C574EFF4;
	Wed,  2 Dec 2026 22:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TSQqNOC0ejay; Wed,  2 Dec 2026 22:04:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 484C64EF5D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796249074;
	b=njUhv5Lbu+7rdU5v6F9Y2oeWMsaSjobCAY1kA2PUMMFkGqlxhICSnxkt/QaSenP2KPJa
	 r0JGKCIEzcSUjT+3sP+uUN2e2K6KLJStfxF2n0fa9ails9wp+pRhhluvH93v5Z6pRTExy
	 QcddTMQdYBu9Oq18Wn1n4BCSJGjlL3YVhy8IQ8U20p9oH4EnKUYlJ4JfHMu4PLL+1FnUe
	 Rt9uUK8vE7btcepFMDuzPznZ2C7ip8/hRJlX8XVtXW5zJHF4XCtBStubRXjFsMdXT06IN
	 +dPt0DDWkrlm/NxzgMDdlQhVfAAJhMHqOHmTs+50eyu45i3WhIXmLKOdR2qI4XLuHjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796249074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+QQFIfQeiBuCOK5q+0xTT0NEIFvuU5zHFgBL0EHOdQ8=;
	b=lfYKu0T7IMIQ7TJDPbF2lJJnD9akGAddotq+RxQZGUc8LY8TEUJG5W6yEeBhDRlh6wcr
	 sCq08RSiywB3ScSUfAy3EHNkiIrF5pxyVaoo8AAOiQ9mXsr5A/HJED6RJMxrCJI0jrzQK
	 gqdU+58J2j16BSsi+dH3uGS5ASwDwPZ0jl1QGC3Y4RkCJ+OtJbOyaoVxRahdjqrNP1vFP
	 R1ou/bNRlKzA5uofjzMPci+YND5WtV/mTlUMP1qn60IKjP70JIxfOeYB4YG5u5tHbkja1
	 Cb7HyVsvZf81JX3wcvnMVF8sDrL6qi3TdmjW/8d89EVQmLQ2rmfs2e8FfEVOvnWSYWA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796249074;
	bh=+QQFIfQeiBuCOK5q+0xTT0NEIFvuU5zHFgBL0EHOdQ8=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y4DO4fPWQ4OWJbeCaWXhNh1+MMvrPNEGxrZzGhgoMly1UgAwIc9OjyObzHwKjHhh6
	 5w0NJ9XCWQf3T4I5anNKT1rO6Vq/3OkgJ8W9XPXrUQlY8aw5wIgl/wz6DKaaytqwdm
	 l8Wd7OBrXSfu2aAJJgjvpWyBhI4rsR6zGvmwyf8WaivW5mhx8VZTcr7IsOGqadQmbx
	 rL4HqxCq+N9WxHR+bUwqX8NUKPE8MD4DtYKDuIkCfaVo01c16Oq0lP20y56pBYjLJG
	 P9xuA8jLjC8q3Ck7hjzLpjSuoUdH4xd2SbE2x1bYi7bsnMpwjb1Z9ebCatbPEKDDyo
	 eQQMBWtMgsB9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 484C64EF5D;
	Wed,  2 Dec 2026 22:04:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EB26296
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 22:04:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 003926F6BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 22:04:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BLbi8eL0CqPT for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 22:04:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CBB76F6A1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=moriyax.kadosh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=W8EZN0qd
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CBB76F6A1
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 22:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796249072; x=1827785072;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+QQFIfQeiBuCOK5q+0xTT0NEIFvuU5zHFgBL0EHOdQ8=;
 b=W8EZN0qd/Gwyh/T6i8XSr3BYw2xpiVVV/R221ydCvr3mEOXIJs7NfOY+
 JZ3hLz4BApEpPJwfu+CMNK4Kz6bru56N4xssILqe/aWJRZLcJtKGE2rwQ
 P4GT4PM/aP+ZFk+ADqFAA8QZYbNYjUNBtrfFo5VsxC9BpcFFT4m+es0WC
 RpkzT1ltNAJb1jYkAuJBaHaE13HNL/w1u5xWhq+3AFNx+9HnolB9YKKsp
 YTkhhjVeBQH7AqdHDKd23ljVUhLT97IyyUJUoqwWFuPRZtILBiDEfyn3r
 B1ZYG062aBJ4an8zuNUkBZsul0ErkTJFIOFcikW3PKELD3niOaqsq0ALY Q==;
X-CSE-ConnectionGUID: /ZI4V/7CR2acsXUWNjBKCg==
X-CSE-MsgGUID: hTDEAbtCRn2B0Cpdr8gcFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5193892"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5193892"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:04:30 -0800
X-CSE-ConnectionGUID: IVZGMerHRkmTxNsbx2nOQA==
X-CSE-MsgGUID: SbG+CCyCRUeah2Y0cmbSLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15285648"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:04:31 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:04:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:04:30 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:04:30 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by LV3PR11MB8579.namprd11.prod.outlook.com (2603:10b6:408:1b6::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:04:27 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:04:27 +0000
Message-ID: <fd377830-d5e5-4f2d-b555-946877426b3b@intel.com>
Date: Thu, 3 Dec 2026 00:04:20 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 2/2] igc: Flush pending Tx descriptors before
 returning NETDEV_TX_BUSY
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Benoit DE RANCOURT
 <b2rancourt@gmail.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, 
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, "Gomes, Vinicius" <vinicius.gomes@intel.com>, "Sasha
 Neftin" <sasha.neftin@intel.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
References: <20261004152840.61222-1-b2rancourt@gmail.com>
 <20261004152840.61222-3-b2rancourt@gmail.com>
 <IA3PR11MB89869C7A76B0187265292A44E5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <IA3PR11MB89869C7A76B0187265292A44E5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0016.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::18) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|LV3PR11MB8579:EE_
X-MS-Office365-Filtering-Correlation-Id: edb0a73f-9d28-43f1-4c45-08df50c03bb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261021135927099003|261022105027099003|10067099003|56012099006|11063799006|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: hG6X5VBsnSUOjC0UKu1zrj27fnAyAQUXbEzFL18NhrYcteVCdodA9N2NyvoRs6wrUIZiKy/xiA31tUIuxLb5sNqMRHPqNTDDstbUIp4JRKXItBTqLXn/RfFtDJo0zrJZ0z+Ly1pIx8MqS/L86hPyt9UFPpIK7qOlnv49dqUCZxa83qMSp67AAqers7jVZyZ9oJTfY6hzk0Zb1ibNSDXDaMShFxnVy5qWhJSHLNZ9g2pamGAHRbuSAEitAi8YCRxzYpfHmeUlNs4rgKwUpINd955WiyEQnyZAxiWBblPZRJf2SSLyHl5u/uTPcGbmCCNwY5ygKJwMRvtWjuGNUSNJRLOMEL2tIevzgfR1SoeENPE8Fm2Y0Hw7/vuskiht6txZXugC0AHUJdbHlxN5/H+3UA0M1MBGPDylQ3Vm5gFinRS2fP6W8WCHLVFlD3c9zD2kyQjSFwkPObpBsuqYOSyyXxP2IoWD2ohpIZ4067582IBmlASut/DJSryb3UQBvGberA1UEFxxuoCONrOq9kae6ia4K0q6PltbYSlBHvPoFI4e2SX3hxCKEU05/h1sSVXSdPmGhVZMKZBQIpacoeMylyTBezaQ98n5SyW7d7LQKwMQ7u3vEjtD0+VufD/gXL2/aosxPbrC7NK0xtdWCUKXYFtXM6T1wJi6TONxIAvrmDE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4645.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261021135927099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkVGT1RHQXJhODU3Z0NtNjNKOWtBbmFtSkNzVHpDV21UaHkwcmlvQnZNcnhz?=
 =?utf-8?B?Y2M5N0VablIzZkVkVklrVXpoN043OFZYU2xITDUveDJYTlZuZHUzM0NPZm80?=
 =?utf-8?B?eEs0YjgxcE50by9TcFpvRFZxK1I0QVZWd2lhTHZEQ0pkZk5OeGVZRC9OZkVh?=
 =?utf-8?B?TzlXUkFGZXJhS3Z3WmMvdHFOMVJGeXlKR21vSGJJUWtuVkViczBLQjE1ZFp0?=
 =?utf-8?B?N0xDeU42M1B6NjRkajlJWm9FeGR5M2h3ZXlCN2hSemNnWU5Xci81RlV4UzRS?=
 =?utf-8?B?YjhKRE82V3VlZW4wOVhEMkdBUWtDNmRWTTJLSFJjTTFITFdpMHZCWDJBUXQz?=
 =?utf-8?B?ZW1hTjNUSUNmN0hCYnFvcEhXVlhBNDhhTHhoMjF0WVVyQjlwWTNWS2k1ajNx?=
 =?utf-8?B?eHdWR0xUbGRPbEc0ZXJYRzZVelgyUjBubE03NnlJREg2TTNPcXBqS1UvRnd2?=
 =?utf-8?B?MjlJZ2hFNjJMNkdPK2VCVmhIdTlRQXBrNkZVenFRQU9OZ29XTTdDOWxHZEpt?=
 =?utf-8?B?M3ZwaVlEZ1FRaklhZGczMld3UDFYNnFKTVBlUUlRaWUya1NtWHZvWXA5aHdn?=
 =?utf-8?B?b0ZSSnRrdjVyaWxuekMzNHU5c2QyODBMUTUvdXIyOHpMbXdBVjRXY1VKdk1K?=
 =?utf-8?B?YWNMdE5oRS8wby95bmJRRDJ0ZmVENm5nTHVvV2c4NnIxQklLSy95bkpmRnVH?=
 =?utf-8?B?bk5XZVY3ZUcxMlJ4NWp1MWFMY01wZGlZR1FHb1V0VDM4SWhZSVpWbXp5V1J5?=
 =?utf-8?B?SmxvNnFJUis1WGFnWDI3NlFPNVR3d215SUJlYVJyVHFHc1BpVjc2RFBSMS9i?=
 =?utf-8?B?TGVmNTRVUEFRNVpxRjV3UFZSdHQ3MUxRQnBFbzFjSHAvMUpIM3FXOFBvc0Mz?=
 =?utf-8?B?amZrNURScktQb09zS2Vpc0hQWnVqUnhkYlhWLzEreFUxSFo2Y3pSZUpTS0xh?=
 =?utf-8?B?Tyt3OHhNbEJoUmZrem04UXRnRWMwOHF2WHo4aEI5N1ZEdmhxcHUwRmV4NmdR?=
 =?utf-8?B?NTlLYlJuSnB6azQveSthT3o2bnpERUVENStqbjRiNVViVHlpa1FFVUJNMUpE?=
 =?utf-8?B?bTF1ZmF3K1JGVEpreVh4djQrRm5EZlFKdVVVT1ZBL1VrWVdscDFab2srQkR6?=
 =?utf-8?B?eU1paldwSWtMUzBVVVp0MHVlTTZZNkczbDNCYmlVQWhOcVlUT21lQjR1bWc0?=
 =?utf-8?B?TUxOSE9tWG0yeHd2cCt3OVJ2SVBheUZEazh0SjQrRUxtRVRaZ0JuODhRckhT?=
 =?utf-8?B?RzdIdUhxWlJlYXMrb0g1WnFMbDZwQkhRU3FncmgzVGNFNG01blRLNVlQeHVk?=
 =?utf-8?B?Q0ttbUttZzZQSGxCaHE4WENiVnlQWWZGelFOV3BEVjR1SUlYeUhSc1VpRVZr?=
 =?utf-8?B?OHROdEpzTDNmNWdsVDJlbW9FT2dCekxFVG5nUlI3aUhCU3ROTlQ1aENsL3Fr?=
 =?utf-8?B?b3lTRmhOTUNjck5aSE1tUVpYQit4cXBBa0svUW01dDAxcXlOVGt3ZjZ4MitN?=
 =?utf-8?B?MmdRWXZSUXdiWjY4eFpzNjFaZjJ4UEk3R0Zla0Q1SXEzTFBucEJIaSthVXRX?=
 =?utf-8?B?TUtaZEFGY21oUk5ORUVaWlRPRzMxcVYwRTlQQ1dMWktYVmpBRGp1M1I3ZXk3?=
 =?utf-8?B?Z2RlQzU5MVB1UkpEdnhQdERGOUdTWG9HSEx6SFoxYXE5Q2lpTkZmS1Y4K3lJ?=
 =?utf-8?B?bXZTQTJod2lRMG0vemY4RDlxdkFXMERzK0ZlKzNLdmFBbkJnTVRreVpQZ3FD?=
 =?utf-8?B?akRuc2NYMkR4dlhZbXNGcmZFQTltd2ZYaHRFQWNJdDIzZXUvYlFKZkFvK3Rx?=
 =?utf-8?B?bFdtUzR3YkR2ZERlbXJIVnRsM3VtN2FMSnA4V3lsM2R6RzkwRmNpamVhTjFa?=
 =?utf-8?B?TU0xR2FpdFp4cEROT3d0MG5aQldZM0Q4QldlM3NuUWczWElLQlhXaitFNS9i?=
 =?utf-8?B?UFBMTG9JKzN0MkI1NzlqRVFIVFBvMEVyVEdjRVhHVUZXZll0TEZWYStxR0RF?=
 =?utf-8?B?OGtGMnJ3WmdMQzhpcGJWdzNsVll1TjhyMU9jaWk2U1AxMHR2M3lUNWtuZHlM?=
 =?utf-8?B?Tm13UTBiRDJBWGFDWkF4MFd3T3I3MGpsZmxMMTVGb3YxV3JyTVFuOWtQdzls?=
 =?utf-8?B?OTVuVVhEL0U2c05yRzBFbS9SclpkRnhQUFU3WXI5MnRoaThYZ0cxVlhaT21I?=
 =?utf-8?B?QWRIT1k3YXVSYXZkZ2RaOGhLQU5mTkRyTkpWUGJ1bnJIRGxlOGJWNXM3MnBT?=
 =?utf-8?B?S3VoT09lc1JqRUs4MmJSS2t5bjJKYzVxOGpUUEUxYmFvL0VFRmtkYU5qSUVz?=
 =?utf-8?B?UXhBSkE4bXc1L1o2NWRiZDM2ODh5dDgweDhQazMwUTRqVHJVYTlEZz09?=
X-Exchange-RoutingPolicyChecked: KTLlk28TB4QkOk5yM/H4paZBVjXr7vudyixKS/wzENaGeHpNCP//CfzLCUS+XTR71w1caqC9/vAtVRQgO5zb8rAF4HI8HWoTZvAFE/Brr2xg8B8jWINXQak9Gz5r75bzpG5zM12s020SdI4u+Y736SZOLQdXzcK4BZHxJd8e2NG+0oGxae4+5yjcsnnP1NiKoMl06MoQuAFjpUArUZYb4uSIJtrpAvd+kElchwzzkHWQq0n9JNz132pC997Ibq7GsHUDVhtAy4jdnmNZMHA+Z1li63WUqLL6YoNFeRwffpcZt8UO12tQUZeml3vTcT4ho6MGqCJ3RqNzGKqDcmFvKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: edb0a73f-9d28-43f1-4c45-08df50c03bb1
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:04:27.7130 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LWIrWjBBGd9muLkMcTvadyP1fAbTmgyK5DIqk6Orqb1jA99EeJ4o5DtyNRKVLuYz43i/z1Xdea0plVVGY/3nhLK8M4lu1VDdxtQuTowBP7Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8579
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 05/10/2026 13:22, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> Sent: Sunday, October 4, 2026 5:29 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel,
>> Przemyslaw <przemyslaw.kitszel@intel.com>; intel-wired-
>> lan@lists.osuosl.org
>> Cc: netdev@vger.kernel.org; Andrew Lunn <andrew+netdev@lunn.ch>; David
>> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
>> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
>> Gomes, Vinicius <vinicius.gomes@intel.com>; Sasha Neftin
>> <sasha.neftin@intel.com>; linux-kernel@vger.kernel.org; Benoit DE
>> RANCOURT <b2rancourt@gmail.com>
>> Subject: [PATCH iwl-net 2/2] igc: Flush pending Tx descriptors before
>> returning NETDEV_TX_BUSY
>>
>> When the stack sends a burst with xmit_more set, igc_tx_map() defers
>> the tail register write until the last skb of the burst or until the
>> queue is stopped. If igc_xmit_frame_ring() then refuses an skb with
>> NETDEV_TX_BUSY, it returns without flushing any pending tail write.
>> Descriptors of packets already accepted in the burst can therefore
>> remain unexposed to the hardware.
>>
>> The queue is stopped at that point and igc_clean_tx_irq() only wakes
>> it once TX_WAKE_THRESHOLD descriptors are free. The hardware can only
>> complete what the tail exposes, so if the unsignalled descriptors keep
>> the free count below the threshold, the queue is never woken and the
>> Tx watchdog resets the adapter.
>>
>> On an I226-V running 7.2.8, in all 25 Tx timeout episodes of the test
>> described in the previous patch, the stalled queue had pending
>> descriptors after a NETDEV_TX_BUSY return: the probes inferred at
>> least 214 of the 256 ring descriptors beyond the last tail write. For
>> that queue, the register dump showed TDH = TDT = the next_to_clean
>> value recorded by the probe: the hardware had completed everything it
>> had been given. For example, with queue 2 stopped, next_to_clean = 190
>> and next_to_use = 167:
>>
>>    igc 0000:08:00.0 terra: NETDEV WATCHDOG: CPU: 1: transmit queue 2
>> timed out 5353 ms
>>    igc 0000:08:00.0 terra: TDH[0-3]        00000099 00000091 000000be
>> 000000f5
>>    igc 0000:08:00.0 terra: TDT[0-3]        00000099 00000091 000000be
>> 000000f5
>>
>> Write the tail before returning NETDEV_TX_BUSY. The refused skb is
>> left untouched; only descriptors of already accepted packets are
>> exposed to the hardware. Those packets have already been accounted to
>> BQL, so flushing their descriptors lets completion processing
>> progress; the refused skb is neither mapped nor accounted here.
>>
>> The previous patch makes this path rare again for common skbs, but it
>> remains reachable, for instance when the linear part or a fragment of
>> an skb exceeds IGC_MAX_DATA_PER_TXD.
>>
>> With this change alone (without the previous patch), three runs of the
>> same test on 7.2.8 still produced 10751 NETDEV_TX_BUSY returns, but no
>> Tx timeout, against 25 on the unpatched kernel.
>>
>> Fixes: 0507ef8a0372 ("igc: Add transmit and receive fastpath and
>> interrupt handlers")
>> Cc: stable@vger.kernel.org
>> Assisted-by: LLM bpftrace
>> Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc_main.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c
>> b/drivers/net/ethernet/intel/igc/igc_main.c
>> index b94a08791102..16f2ca32f5f1 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_main.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
>> @@ -1621,7 +1621,11 @@ static netdev_tx_t igc_xmit_frame_ring(struct
>> sk_buff *skb,
>>   						&skb_shinfo(skb)->frags[f]));
>>
>>   	if (igc_maybe_stop_tx(tx_ring, count + 5)) {
>> -		/* this is a hard error */
>> +		/* This is a hard error. Write the tail for packets
>> deferred
>> +		 * by xmit_more before returning busy, otherwise the
>> stopped
>> +		 * queue may never get enough completions to be woken.
>> +		 */
>> +		igc_flush_tx_descriptors(tx_ring);
>>   		return NETDEV_TX_BUSY;
>>   	}
>>
>> --
>> 2.55.0
> 
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
