Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1F2606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 19:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A9kTNR3v;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cOSZcPqu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C52C680C87;
	Fri, 11 Dec 2026 19:37:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zPBeCcCvHMhF; Fri, 11 Dec 2026 19:37:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CE2880C93
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797017852;
	b=o5g7z0VwLUUM+Pp6qZYnlAgxnrS4H9QbBqfans+Ii0BH1cVwEouba1gjlVgwMM/zzvTs
	 rP4RvULLYHewFgXPJFgXUVnc2TxQNV67WUWHoF/6B/rrFUYcFnL5lsRrs+tIHgjA9xGdb
	 1Fz9P13gdUHJ7hKuLFMOy0mFoO0b1MINTFa2x977wVwZvdz6c6BTKAAkfOaMb9MvfvMCm
	 k4WDCuEaBxsF7G43a5fcAMwcPPruKedgUAcu1d/MDMJSB1OhcTcXgZwMpXshs0WQOxIHY
	 mdoe/gbGP7CHEtAQO0QBkJy4HUM4QchrveEvVA1ldHkb37qVDeJRmjBppQcJ5qmsVrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=lntMej7Ija/3R43Sgg45lv0mPGBa0xTCqluj1ydmdQQ=;
	b=gS6PdJqSHWLJCurz86J1qvQ/dFcFrqR8WfiztwgGMP7HplkI3zq9VJc/oWyo6xaYuB3j
	 /QtepSQGWTy6sC/eVvrFZHgUAmcInw8mKzrhvq1EKD6SPjabca4oQKLu4cNwDWXnD1ZAb
	 xU7YouadbLiJgxe1oV1kGSy5kJnrAoPUheSlZmUObgbXEyuTAlZr+WiugB+cuRCvqJush
	 AAccKTf3OWSNVonqoZ48zSxGAL4WddyE5DJfyz4KzqVMR25drcU1JLiTqkus1Va68dmiF
	 mYQUYtlO0x5IVkwsrEPnMILjzMBLtR47cow4k8EiCjHX2rgkpARWM3dcTg+P3NHWdXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797017852;
	bh=lntMej7Ija/3R43Sgg45lv0mPGBa0xTCqluj1ydmdQQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A9kTNR3v9FwEQjayunvAZxtmjFr0XwP3nRBuCkEWznSG4oCquPwfiPeKa73mOJ9g3
	 A4oa6j4jraCnJWD2RAk9V3dXRWgXOQgOkBjB9YA+dOxlc5WaZ3XmeSonby4nit+w2J
	 0Ntnhtvon4GgRrq+vsn8sIzkoWuFuQFaV3bZrHgpn5fZ1rhsrdacErl83FNMzMnXSB
	 sjVU8HreZF6ENOM5gK1f8gw73mv0QYrIlvaAVQiPLy4Ghiu1OMVBr1qs9qZ0chY+iI
	 jYKGdG9/s4y8Jq/QrEFDSmmfYrCzI9Qekc3P3YiETGh72d5/daBaFQ1J0SBNibOoDj
	 +zpLRMZC6r3wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CE2880C93;
	Fri, 11 Dec 2026 19:37:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 613BD111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:37:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4744D60B04
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:37:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DFP-AH_6kLXx for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 19:37:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A17A60821
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.18;
 helo=mgamail.intel.com; envelope-from=emil.s.tantilov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=cOSZcPqu
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3A17A60821
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797017849; x=1828553849;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lntMej7Ija/3R43Sgg45lv0mPGBa0xTCqluj1ydmdQQ=;
 b=cOSZcPquDPgOF+4rrwfGIvUfTQmVmFUFsrr9iCZIsR9+jxdQytf4DVzU
 IeGYBvRctcUFB4aS1rHrh/P1tTXEJ/j0KESFEto6N7jfERAVR5e1ttsCS
 SfT4pZs+VhZh5ot2sN5MrPrpZVCWGU3zYfncz7N+lwLInW6MriTBBeAFS
 d2pVEFHO7nMyaiZOcXm2JHNR2WN5opybMSG8qmJdJguCK2e7CNoqbxhlF
 NSbmVUniTbdZBrUQ/caqFbFuW4fujxtqxPsL6usvYiCBUcM4UbddpgeFL
 NaZS3wUrbJ10eXxw7kfNnhLH0VSYMSAZCf/NUcWCc1f4dr0UcrnDZFnrY w==;
X-CSE-ConnectionGUID: axK3aMQqRM67PNo7FWsmgA==
X-CSE-MsgGUID: 7vPW0nVASwCAqUjqwPLH3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6065507"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6065507"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:37:28 -0800
X-CSE-ConnectionGUID: MbBKpKX0QbS3Xln6lH1Ccg==
X-CSE-MsgGUID: 6aAt4w6oQQy8PO1zWN+YLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15960408"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:37:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:37:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:37:27 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.69) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:37:27 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5) by DSWPR11MB9798.namprd11.prod.outlook.com
 (2603:10b6:8:3c8::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 19:37:25 +0000
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b]) by SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:37:25 +0000
Message-ID: <5c0524d1-63fa-4273-86aa-2b7aeebeca7d@intel.com>
Date: Fri, 11 Dec 2026 11:37:22 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
To: Brian Vazquez <brianvv@google.com>, Brian Vazquez
 <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 "Przemek Kitszel" <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, Pavan Kumar
 Linga <pavan.kumar.linga@intel.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
CC: Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay
 <joshua.a.hay@intel.com>, <linux-kernel@vger.kernel.org>, David Decotigny
 <decot@google.com>, Li Li <boolli@google.com>
References: <20261209164955.540174-1-brianvv@google.com>
Content-Language: en-US
From: "Tantilov, Emil S" <emil.s.tantilov@intel.com>
In-Reply-To: <20261209164955.540174-1-brianvv@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0138.namprd03.prod.outlook.com
 (2603:10b6:303:8c::23) To SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB186312:EE_|DSWPR11MB9798:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e38c51b-8c95-403e-9251-08df57be2efc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|921020|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: OCP1CHSY2pBCC5t8gySUVqBDITtREgsMR/iSOvrZ5baE5QA7xw/yJYgyj/8XWQ0siEolQOsFCxzU5DD51oE8LU4TAsAgMDzQuZEJx2A5DOYkqJ7ZAA05MqMfRKcsaJkzjUy77VhKgDHiEnngt1WO+E+yhstYpkCk+1g2jwWwa9I1VKRpJ+kQ66bbh3ws5hr+YOdXHWLfCmN10uDz/eXx1QEsZH0ifJeg7IDuELAxCNwgDUyHX8Dp6S49FF7QZ4ScJ/NeJy3TSVsscaZ+T3/Qk7U7p4lmjDAhWZl+bAH/30LifqzrbuwqqY3b87djvlplHdyW/EULu/Mt3g5I/KZKbdfRzRIZyO6mAP0RaeQOTT+emG8YJdpgX2PtGjh3cTXLo3d2Llb4pmwVAGE+h7oZK6pev8DPKZaz+7mNfHMUVFHRLTcEouIe9p5qAe6IQFfArqDnOGYaf5G+fHrzN+kO4BzZfNYv/r+9oru2wDlGvYvbx/dvlcXohzMhEEBGIVvsXWpp0DHl5IEFbtPbaCpSJ4QBOZiUClEK7boTZOK7JBLfGhyU8btccRP1noC0McZUvxWpPBTzL12Mpw1M4MwYxZwPBG5VIqUlV+UY14mX01zYm9vKSFAiMIc08fu6q77Ih9ZESiXTyH5WoK9Uzhej217jl+VFDz3/9bDQmoi6cUtxIFaD6yGlxsBrdovuRIqHEjpS5Glr1f+hy1J0rNzGdw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR11MB186312.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(921020)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enVxbDhHMFFnQkhIL2syMjh2Ui9WZEdtWGJLeTVBVEFmZk9KWWxkL0RyRTBn?=
 =?utf-8?B?SFNXL0dWUWxlTHlCWURrMFpKL1U0eXl5QTZ4aVNSVXV4RitNSXExWjNITnVs?=
 =?utf-8?B?Q3FON3hwV1h5S0h2N3cwNXZDeWNEbk04dVBIb0RZN1hZUENTSXFBaUIvWVo0?=
 =?utf-8?B?TUdoZ0dkTkpZWk5DNHpKMytYOHFqeG1uQThPVGh2SmE2UGY4RUlKWXJUcEhX?=
 =?utf-8?B?SEYvQVpsL2pIUDhJVWV2TWlCK2d2b2dVOWNyL2lTQjU2NTBEcnNXWVBhbkJM?=
 =?utf-8?B?K3ZVTDV1bndvUlovZjRTblNFTXlpSDZBWkY5Wk1xZVJOdmRibm1qampuejIw?=
 =?utf-8?B?L1N0VE5tdWw1NzRZUmhITVVqdnJna3NsSk16UzdvVUErVGRGK1QvVGhZKzVm?=
 =?utf-8?B?ZlIzUjdCNTNDdWs0dXBUTXpYeExpelM3OWduN1owRWF2S2laZngySVhEK2Rk?=
 =?utf-8?B?VmcwQjNZK1hHdHJZcVk4dlIwNVltaGxUZzZrTnhkdUV0cWlVMWN1ZEF1bkg0?=
 =?utf-8?B?YWFaRjgrN25pVWl3QnlieVZsejZRdFRJcDlUQ3FyL281alZSMnAwdG14S2Za?=
 =?utf-8?B?ODFGNFk3U1RlemVGT0lGYXVCM2xBTjFMaFhsV3Foa1NGNzEzNGN2Zk0yWU5F?=
 =?utf-8?B?TmZzWXM2S1F1UXNpYkNyVXFoalgwMTVmN1hYVVI0VmZxMmlualhUOW02dldE?=
 =?utf-8?B?Ymd2SGVCM3Q2VmkwN0JYY01zc1FDdklXM3BlQ3h3eERFeW5FeXhLc2MzM2ZD?=
 =?utf-8?B?MTJEVmt5eDJBN1Z2UVg4azUwK0doc0E1eVpHNU5WNCsySnAyUXM2dnR1Wk5o?=
 =?utf-8?B?M3VPbk1vOFQ0NUhjU0xxRFNIeE1qT3l2djYyMUtKUWs1dndOYXczVENpSWx3?=
 =?utf-8?B?d2VJTTRibUNDeTh0Y0syQkJLOFBJa3JvdEFUSnJTdGNBdXZvNDdUQWl3N29G?=
 =?utf-8?B?enUvKytEN0hnV3lHQ3d2VzYrMmVPM1VFTHhPMWpxczBhQTZ4cnlCcmR3U1Vq?=
 =?utf-8?B?cmh0bURMMHJFTWx0YStNUEc4TWVwa2NPOTBXQXIzVWk5RHRaSEZVTUpNdVFT?=
 =?utf-8?B?L2E2V0VwWWRNNGZ2TEovd1hacDFBa0h6dHd3S2hBT0dsajY5anVWTVpXSEoy?=
 =?utf-8?B?VlY3SWtrcW03MDh1NlBFWTFVSzBGZWlzeUdoajdxZFowczVDSk82QStYb1NS?=
 =?utf-8?B?Y0Z0TmtNWUNGWUdnVEpuNmorRGc0NElGRmZYUy84ZldwSlFIN0Q1L2ZuNU13?=
 =?utf-8?B?QVMvS3BrWnlTd2t0bTdtODRwUy9GY2x6aVo3M2kxWjhjcDJobk9keEM4SnZj?=
 =?utf-8?B?T0J1ZFRjVVgrZk12WldpV1VpN29meDhxNEJBb0xYb1ErZm04S1VibnRJTUJU?=
 =?utf-8?B?bmZSVC9jREFoNXJ5TTY5aGtncnpMTWR4bkprN0hJSTdUN0tTeXZLSzVaQVQ2?=
 =?utf-8?B?dE5IU1l3UXFPSFVYNjNhd3JNL1QwMCtHeWpZZFBkbHlSOU94UHV6blFMZXhU?=
 =?utf-8?B?RFpEK0tZSzBiVk13eTZtTFZweHpxVThocHVqQlFOWHoxS3QyN2cwZkQrd0dO?=
 =?utf-8?B?MUFlOUk0R05uTTZoWU83QzN5Q0pISjY3eSsrKzltbzNsN04rVWpTUWtmdEls?=
 =?utf-8?B?ZUhoNDl3V0VoQWhjZmR0dXJxWFBZQXZlalV1Mk1RZVdMZlFXdEZPeUxWT2JT?=
 =?utf-8?B?TUlBLzlvb0lZNk9ja0VXWUllSXNRK2FQc1BrNXNxODZCMmc3SDhYd1VKai9s?=
 =?utf-8?B?dUkrbVZWNGF6Qy9NWnV3VHlkUjdwbzQ2cmZ2SmQvU2Z0OWlMbUk0MkI4UXNT?=
 =?utf-8?B?VmMwN05Ha1RpRW5zS0F1T3RtY2hwTkNrMXdpVXdaaGl3VUhMRElwc25PdXp1?=
 =?utf-8?B?ODczTUxVSWFTclZ0SmRremhOU3N3Rmp3ZG5sckFWSUpBNGg4K1VzQmIrMVFJ?=
 =?utf-8?B?bGtaZnk2TUFmUy91Q3F5dUlaT1pZSG5tdlhYY1VyekhHQUNrNzVVU3ZMMUlv?=
 =?utf-8?B?TDZUQ25yMStycGZmUVJKNXMxOWFhdUJzVGhLeWdDY2JpU1lUZzZ5dTVpTElj?=
 =?utf-8?B?cDNheTNiNmNpYUxKcXEydjhoOHlkNUQ5UDhVMGROWGM4b0wrL3E5S1BQcWxK?=
 =?utf-8?B?Y0MrTG9QTkZOa0pobW5CQmRnK2xDRVpyZndMblBkeDB3MEYyYy94MXNlSEJv?=
 =?utf-8?B?YjlwS2tpVDJUM1dVRlZKWjdYa2wwZlFBbXFsMTViamJHZmtLNzBnOEphREZK?=
 =?utf-8?B?TVVoWUc1OExyQXQxakM2dVRORmhzRmEwaEpjRk1ta2FRclJnNjZlUmF0WjNJ?=
 =?utf-8?B?ZnNpbko1SFEyN2dZenprR3dJQUNJUE13dHdZZWhRQ0JqRWxuNy92UGZ3bzZV?=
 =?utf-8?Q?4erqQzI6zNO6PbKI=3D?=
X-Exchange-RoutingPolicyChecked: pGbinjP7vprUUJArDQsToq3qsY8O/fYiJ9KuY2VAZFZZOJ90vh9ZtinLwCId2eirMPJBLEfQrZDDY6E4fWk+rRBYIOln/jjPizI82qWbkSK/iy/o400YUY8jmhlujFVawbu8fHqiIAEzIbCJMh10X3EzvKnNM0CvE5HjrXZxqq1sedPr0dGL2IOvc5oNYA+g6F+VU0xbuTuH5lZgBTOjvIs9uqtdEtDO5HQCHJXfd4cil1Yzh9fBfXPQflucubTNb32ou16crOClxHGRcTNrBV8m6xlLOEth1YYs2zSC0/Mg7TxB5ZXBnxbLJKPcVokZe2OjsEQPr+mclS3WCJ4lgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e38c51b-8c95-403e-9251-08df57be2efc
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB186312.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:37:25.4843 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DQyrUWvhVzkf6+Yj2bbIUN1UybPjIrZSgzBq590yTQmNsJ6o+856gBcmdChcYzTByhKD3mdyEQuJzjldvR0mcoxNBj2Gy5XJh5jc3tkE4yI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9798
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 8:49 AM, Brian Vazquez wrote:
> In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
> qid_comptype_gen to determine whether hardware has written back the Tx
> completion descriptor, and then reads the remaining fields (qid,
> compl_type, and q_head_compl_tag).
> 
> Without a read memory barrier between the GEN bit check and the
> subsequent descriptor reads, weakly-ordered architectures can reorder
> loads such as q_head or compl_tag ahead of the GEN bit check and observe
> stale values from a previous ring wrap.
> 
> Add dma_rmb() after the GEN bit check, matching the Rx completion paths.
> 
> Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
> Signed-off-by: Brian Vazquez <brianvv@google.com>
> ---
>   drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> index e3a68b4e97d5..113d18f182a2 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
>   		if (idpf_queue_has(GEN_CHK, complq) != gen)
>   			break;
>   
> +		/* Ensure no other fields are read until GEN bit is checked */
> +		dma_rmb();
> +
>   		/* Find necessary info of TX queue to clean buffers */
>   		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
>   					   IDPF_TXD_COMPLQ_QID_M);

Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>

