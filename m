Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDA7606A326
	for <intel-wired-lan@archiver.kernel.org>; Sat, 28 Nov 2026 21:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rfRF4Vhp;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNTRO6HY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EF6A80D84;
	Sat, 28 Nov 2026 21:01:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YOogJaMlITvP; Sat, 28 Nov 2026 21:01:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7C9780D92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795899684;
	b=a0u+sDZjzxSGc5BCtZeW5tyjPTUyERXCX3iiAO6a/2EMH5wRaEo5/dddQMw9K7OyM20X
	 cS8q3EDMgKV8iADvQ8Jgwvf09Mkzc1NNhUGBv6XSKzPuPGUsBtqIGA3DuAHDXrvUyqs4k
	 HlcPb1rRQT+1COBkVx/U3OiwfgohXkTA+uzwg6RBMpCdTIRVovp3UbOxifwVPrJl7lh8e
	 8CrdhosBTvIJ6JHjLOQmnVtvPlZocW6LdpQfbXIynK+LiRRtqCTxDtZnh3RX8fuNpMFfX
	 gg9PGHUa4f0ahmemgQgXUVdKyUbj4PrU1zZgq7HzsM8tfeJsQyw36yTHg652AMJYZjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795899684;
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
	bh=2IH5+epShH7iHJVdro6vkaBRslklci81af+902TzDYk=;
	b=PCVI9ECRgEdlk3SjPr8qvBuAc8t0Prs72LeNq1EMEc1py8j2qh2UXfd1AHIZSWxRncbs
	 0E/NZXQ0MuGBCgtCPyPUDjWhLzhZgoLE9iCV3bbnkKVN/Uwo8Ea7Oi6b/+fGJmTHnQ05y
	 MwMLT/p3yJh1jJ1ttp4wkGS816pF1VXs0/mC3bOGjZCWI7yek77o4bjqCdPWDoHA1diPv
	 0HYN9bKZDgraVvQ6uKptiSilruccTilWVF4s86PlahsIMI9DySE0DmqgSQsdXi1nEPncx
	 IblGUPuJbjphJtjIuwFQ10xTDfiYURBgXok2+NfzcTgahCpdKnJSQR3wcBp21C01Qsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795899684;
	bh=2IH5+epShH7iHJVdro6vkaBRslklci81af+902TzDYk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rfRF4VhpJZ4lMoOwXMXMtxydlthF3Fpstq30v2iyzIgz2/xshDVBueN4ODFUtuu3R
	 wVnY0/r+SyZd5dtg20kIYIhnbjF3xv75N24adxAe5LVEWjoUqLoKGM81eds1CZK477
	 IAu8T9T7tKWLCqnEmGyDyIJTO2jn7rSHldSzSXd2h80W6Uipsw9XM4bg6Y/EkSVYdL
	 Xijr7FudGCC51tV9wM+QL8XUS+CeIk2X23UiXSgPp5i79k6Zkz5l7ZroBlKEAzqTb6
	 +MR2FLp0VQD2QMmR5t1nzauONevSfLJI2JmloMit0KvUMoITxWfHZoNJ9T3rD95OR0
	 Y5q/K0JBcej0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7C9780D92;
	Sat, 28 Nov 2026 21:01:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B71A266
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 21:01:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6135240582
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 21:01:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UgE4wHa-ZNll for <intel-wired-lan@lists.osuosl.org>;
 Sat, 28 Nov 2026 21:01:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 81D4B40578
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=moriyax.kadosh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=cNTRO6HY
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 81D4B40578
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 21:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795899683; x=1827435683;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=dZF5t65b+AWzqrrLNcg7bOhnH7NktfoAD1SzrN+p3R8=;
 b=cNTRO6HYRSQxQcY+kGO3S5riT8OYo0kS4Q9OZvaQsm72YlJ0t5bk2Ua7
 FbGDQMzGM9aNI9mYMm55HY6GTzyGGmx4YTXcDmx7ekz6ieBoMmcl/44jw
 qvNWORMKpamkqkE+8uB45dTglJYjj6zzgZCaKkrn0Jog6wxv/rxYby3DP
 9gaCx5P/JfUBCU1+7IopuD7I3RGEizy3zbBvrm8zVUCKoCC/o4D9unV+8
 Ac/iBMumiSENE8rKK2LQl4GRmARfGq34q+SeS5UTs0AUKURkKLywiFcYG
 P0icxVd6HyNk02nzcPthu2/Qs/kOl9E45zYbgutmvxUlaZup49e4SDqdT A==;
X-CSE-ConnectionGUID: ZV5N5WMnRUeFJtzsBKEgCw==
X-CSE-MsgGUID: 5feGY4DITMi6OceZsD0ZcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4675467"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4675467"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 13:01:22 -0800
X-CSE-ConnectionGUID: KPo5owQwR8aB0rw4Y/AO7A==
X-CSE-MsgGUID: wTH753erQzyRVByfpCz2oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="13217904"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 13:01:21 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 13:01:20 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 13:01:20 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.9) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 13:01:19 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 21:01:15 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 21:01:14 +0000
Message-ID: <155fe372-42fc-4cdc-84fe-f5966cec85c4@intel.com>
Date: Sat, 28 Nov 2026 23:01:08 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/2] igc: Fix Tx stop threshold to cover empty
 frame descriptors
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
 <20261004152840.61222-2-b2rancourt@gmail.com>
 <IA3PR11MB8986BCCFE3F96262762B5B9EE5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <IA3PR11MB8986BCCFE3F96262762B5B9EE5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|SJ0PR11MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: 89e60a12-bac4-45a8-f01c-08df4d92bd55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261021135927099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|261009220027099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: POVt6ImZG+E+MgNQewIxlUwvhWKMD4dsHt+ApuyEC1jo6fRMhN72fQAScAeMm0J+lMpXIrj25MsuaSK2427Rbxf5tiPRHtpjSm3Je31Zkp4EdWCYVON3yUPCkCM6eDJ1ZgYJ6USBrU/ejqEbZ7IwtWruWrFpx2WFTGc8Svm737TsLhJ9cGgyzQncyzPvsnVwY9BDQXZAFE3Sc0WoxZmqs40GE7m7gfkH85tInahHVgupsAtO4vtZBDCd9080DCalAznXbh9EThKOQXii4xpx9wwFLL20hp0/8PBWlB7iCYHoLnnjTc0rPnY2v0hErZOSe5kP/A4f5lfQk3fVzeIA87yzR3U9oCBdXVrOs9WoP+uJuTGDNFxrHiaO1/yafEtKynCXiyYNyEjGFdE0e2zvi/Q44Qh1bkk5YeQNb632whcuvZ7gRg5Z6Y+t6p2bbJeBKxdFdmhAYJyIjUY+8f5OFz4p9WOuVeiVhZpk5RKqIiFLEeJnoBBJmOOkOjwa4pOUcaz+dqkwuO1w2lNL3jXWARtfbE9fJYMoqBvnEe6HmMOSy5FXWMaDMdAr5hAZFkMEh1rUKactobVHvU0buuytdx+JEU6tztVZfdol6d3wTaeEaUwRyDNdTdvr2GSOBWN3tBIReOUeX/MWRke8T8QNrPPvLGjuq9PH3NZn0Iau4SM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4645.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009220027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2tBaktHUEJNUDYvcGlHaG5VOVlnWS96ckZaS05RcDJNWVJVSHNoakhOK3FG?=
 =?utf-8?B?cnp3cVMzOGZrNENvcFo5MGpjM3hmRUp4cTFScER6VmRCR3VyNmJWdjgyYmQ2?=
 =?utf-8?B?d3J2Q1JaM2FMRFhFbEZxczAzWVQyN09abHdhc3lFMVlzbXdCbG1COFdWdTBv?=
 =?utf-8?B?Q0VOYmpDRUhPNTErSVAvR21EUDdpdFVhY0haTHZFVGFsL1BLZS9xL21tZi9t?=
 =?utf-8?B?akk4a280VnhBYy9FRkpUSmhsT0Jxbm9HMFJQaG5qYy9UcGVrbW5lYWEzNkxu?=
 =?utf-8?B?OVo0MWJYR3dvWlNBUVlabkl4UjMzd0p4TzlndWpuelZtRXZlNlRaVTVpaDFD?=
 =?utf-8?B?aHdLYk56d1BKTDg3aitERGNVVXRGRC9qaHdxZWJEeC9aaUtZN0doVENJblI3?=
 =?utf-8?B?cFB4NFVWMTdRdm5mZnhMZDQ1eEYwUllaZnkzNXNhMklyWFF6Y2ozT3dXc2RW?=
 =?utf-8?B?b3FENmttcndUM0U4UUhCNisxeGdGMzBCSDBYc3RoK0tCcHpMN1l5QVV3TldF?=
 =?utf-8?B?TXUzaEVGcWo0dlVpcWlMQlFEYU5aZUlUd1MwbSt4dUhiVnIvV2hwT1VoeGd5?=
 =?utf-8?B?c093MlU2ZXpuSFE1WU9FRXRxL1E0N0w2RitiM3VxTG1HbjdVYnpLdjE2WDFu?=
 =?utf-8?B?UG1sVVFUenI4S1BZODJjR3hjNDJGZURYL3hCT2laV2Qyb3dPRmZ3dGIvT1BJ?=
 =?utf-8?B?TEtFbktoWTFyOVpsaTMycWQ4M3Iwdkh4VDd0eGVDeC9vTTZtTnE1SGZxdFdG?=
 =?utf-8?B?YjQveFBiZWp5YXR1Ulg0MW5STllWcWRnb0RTZ3RMc1hUVGdOYWhpVGxSY2E5?=
 =?utf-8?B?YWFWTE80OUFXWDVYUWM1U3lTNmVXRHh0OW9iZWlzQXJtUHZPbFRyYTJHYWtu?=
 =?utf-8?B?MVBJRjYxNmJ0ekk0WGF6TkVrMjR5ditDWnlWL2c3MkREMzN5cnlLRm1oRjV5?=
 =?utf-8?B?dmhwQTZwZy9MM0krcG15K0xsK051ZEJJMGV1Umhuays4VGREM21PeWlCRHlC?=
 =?utf-8?B?ZzFLUVArMkRRejViTzVwNzdDbGpLQVpzV0xQRnl0WXdBNFZvZDRwZVQ0Z1dl?=
 =?utf-8?B?aFAxVHZjRldRU0lkTCtkUExZdmwvZklYYmNZM1Y3U0VIWExkQk9sTHppSHI2?=
 =?utf-8?B?dHNCWjdCbjUxaG51c3U4bnF3TFVmZEpER3lOaGx5MmU2YTEwZ2RFODhpZm82?=
 =?utf-8?B?eEdXUmhOaWFxSXN4OXkyV01zK2FCUEtuRGROUkF0ZjkzNkZPL1gxVHcwaFBk?=
 =?utf-8?B?aC9jMG1mMUJ5bTZxNnpxZThEWEdXcDBEQkVmNXh5Z2x3NG1wZ0hkMnk2ZnJB?=
 =?utf-8?B?eDAvYVExaDUyVHVMVzcwYldSdFBjWWJ1L3BZcVJaekxSWk9MQWRwUVlaVEp6?=
 =?utf-8?B?TjNpdk95M2UxamFwQVNkRkxld3BiMHRwV1d2eExTV3Y0ZWduUkRaOWN0Y1Z6?=
 =?utf-8?B?VDhMSnhqK3Q2VHpDdlgzNUpUZk5QY3h4c0RKSHNJejR3OUFWZTQyQ0hKUEo4?=
 =?utf-8?B?K3ZEK1NRMFRpMjVQdDdyUSs1MWdsK05JY0pPem5FQnVpVWxRKzZWS0FCcFFq?=
 =?utf-8?B?dlRlbkI3Ky8rL001bjJpUXNIOWIvMlpVcFJGMVcvWW5PT2R1Slk3YzR4d3ZB?=
 =?utf-8?B?dG9zbFpuMjVpUG8yOWxld3l2RE5vdTVsbzlZVll2RUp0MU5rbHFkdjZJand4?=
 =?utf-8?B?bmJiUFBQWU1XcFc1ejltWU1YUjMwRkExbTFzL056NVZIdFMxZU9ScGluUGd5?=
 =?utf-8?B?MmN4d2VRVGtmcjhqSEdhOEdJUmhZZ3VERy9keng1WGJlTUJTU2xKNG55ck56?=
 =?utf-8?B?YlhiRUF6aGpRS1IwZG5kYkNnK1ExVm55VExTVkt2R3JkWXk4bFVyS3hFR0Nh?=
 =?utf-8?B?c3hyZGd6VVFYVHMrNVZnTkM3UGRrYXhnL0pqUlNyT2NncEhwVXZSSDd0Ylpk?=
 =?utf-8?B?b1FQVlpSc1hNdkxyV0ZUY2VncVJRQU83THJBNXorZGJrdnBCZE1zUlJEMjk4?=
 =?utf-8?B?bEEydWVlYkEza2RwemVKRm1PTEExS1lCRFc4TEpjOE9iVGxBVXF1SDVNVTNS?=
 =?utf-8?B?bFg3U3pucGhHWWRpMGVjY3VZL0tFOU93cWc1UVV1NnIvbG5NL1BEdGxPU29M?=
 =?utf-8?B?VmNzYmJKUUNZbldNeDhvZkdSVmlvR3J5bE1qd0h3V2hqRFJvclJwSk1GNVR6?=
 =?utf-8?B?ZkJjc0RDZ2o0YzlTMUZnbEV1WDgrb1ZLeTFEY3l4UjM3ZE12cU5hOXdPalBk?=
 =?utf-8?B?Z0JWZ1R6OHRtTzA5SnpJWStHcEN2QUdzN1dSTkZmT2Q5OGtXc3VKZmVDcUZQ?=
 =?utf-8?B?b0hNZzF5a2g5Y0JEMXowMzA2eHBFdURlb3FrTm96ZjNmZFczVkhkZz09?=
X-Exchange-RoutingPolicyChecked: bTBIw0Gp0s9gCS07ektnkImBv9lQtYN9CyyfSHkR0QLx1Be1fClx2+QIQbwh/HjEaRw5R1qkWtQjBTepRFPRWlphvtVf6NRtzfLedPq0zugIFHw+W2au65QSfrW6hK9/bRlIcgVBMi2jgkG5NSWGF1fDmogFc3YP2HQm4/Lgd2wUKdpnh4t+P+ZJzTZTELuNMYf4ZnrKpUuvQj8DavctitQTINQBRGsv+pP+gADwbErY1IP5ByXgjKSAVS8vUaZhN88YXVH34WzyNCJgz2LbDXrWZ6AKiH2dRLSIDfVQl5KESuxOpxonXef84aDaCQceehMl+HNXM8imVO/tk7NRPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 89e60a12-bac4-45a8-f01c-08df4d92bd55
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 21:01:14.8258 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F5KzRGbI2tZ2xx2z/V7YOBrunYUu3ZiZ1tzu2Ws7QzY2GSE48t7lAAXoBNpJ6ovLtIxMcyqKp+uXnDmuyPuypg584SyRIZwZ/aaB/DBBq6A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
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
>> Subject: [PATCH iwl-net 1/2] igc: Fix Tx stop threshold to cover empty
>> frame descriptors
>>
>> Commit db0b124f02ba ("igc: Enhance Qbv scheduling by using first flag
>> bit") raised the number of free descriptors that igc_xmit_frame_ring()
>> requires before mapping a packet from count + 3 to count + 5, to leave
>> room for the empty frame (one context and one data descriptor) that
>> may be inserted ahead of a launch time packet. DESC_NEEDED was left at
>> MAX_SKB_FRAGS + 4. igc_tx_map() uses it to stop the queue in advance,
>> and TX_WAKE_THRESHOLD is derived from it.
>>
>> A queue left running after a transmit therefore only guarantees
>> MAX_SKB_FRAGS + 4 free descriptors, while the next skb with a linear
>> part and MAX_SKB_FRAGS fragments, each fitting in one data descriptor,
>> requires MAX_SKB_FRAGS + 6. igc_xmit_frame_ring() then returns
>> NETDEV_TX_BUSY, which the queue stop logic is meant to prevent.
>>
>> With TSO this happens routinely. On an I226-V (8086:125c) running
>> 7.2.8 with MAX_SKB_FRAGS = 17, routed and locally generated TCP
>> traffic on a CPU-saturated router produced 10890 NETDEV_TX_BUSY
>> returns in three runs of 180 seconds, all for TSO skbs with 16 or 17
>> fragments, with
>> 21 or 22 free descriptors in all but 5 cases. Together with deferred
>> tail writes (xmit_more), these returns led to 25 Tx timeouts and
>> adapter resets in the same runs:
>>
>>    igc 0000:08:00.0 terra: NETDEV WATCHDOG: CPU: 1: transmit queue 2
>> timed out 5353 ms
>>    igc 0000:08:00.0 terra: Reset adapter
>>
>> The following patch addresses the lost tail write itself.
>>
>> Raise DESC_NEEDED to MAX_SKB_FRAGS + 6 to match the admission check.
>> The additional reservation is currently unconditional, including when
>> launch time is disabled; match that existing admission policy in the
>> proactive stop threshold. With MAX_SKB_FRAGS = 17, the queue is now
>> stopped below 23 free descriptors instead of 21. This also raises the
>> completion-based wake threshold from 42 to 46 free descriptors,
>> preserving the existing two-times-stop-threshold policy. Throughput
>> and latency effects were not measured.
>>
>> With this change alone, three runs of the same test on 7.2.8 produced
>> no NETDEV_TX_BUSY and no Tx timeout over 8.8M NETDEV_TX_OK returns,
>> including 613k TSO skbs with 17 fragments.
>>
>> As before commit db0b124f02ba, an skb whose linear part or fragments
>> exceed IGC_MAX_DATA_PER_TXD may still need more descriptors than
>> DESC_NEEDED accounts for.
>>
>> Fixes: db0b124f02ba ("igc: Enhance Qbv scheduling by using first flag
>> bit")
>> Cc: stable@vger.kernel.org
>> Assisted-by: LLM bpftrace
>> Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc.h | 8 ++++++--
>>   1 file changed, 6 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc.h
>> b/drivers/net/ethernet/intel/igc/igc.h
>> index 17f213cc93e4..f1efadbd9f74 100644
>> --- a/drivers/net/ethernet/intel/igc/igc.h
>> +++ b/drivers/net/ethernet/intel/igc/igc.h
>> @@ -575,9 +575,13 @@ enum igc_boards {
>>   #define IGC_MAX_TXD_PWR		15
>>   #define IGC_MAX_DATA_PER_TXD	BIT(IGC_MAX_TXD_PWR)
>>
>> -/* Tx Descriptors needed, worst case */
>>   #define TXD_USE_COUNT(S)	DIV_ROUND_UP((S), IGC_MAX_DATA_PER_TXD)
>> -#define DESC_NEEDED	(MAX_SKB_FRAGS + 4)
>> +
>> +/* Tx descriptor budget for a head and MAX_SKB_FRAGS fragments,
>> + * each fitting in one data descriptor: one context descriptor,
>> + * two descriptors for an optional empty frame, and two spare
>> entries.
>> + */
>> +#define DESC_NEEDED	(MAX_SKB_FRAGS + 6)
>>
>>   struct igc_rx_buffer {
>>   	union {
>>
>> base-commit: a83267db14681b3be481e02a4d5a38177507006c
>> --
>> 2.55.0
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
