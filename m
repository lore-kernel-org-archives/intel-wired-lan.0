Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C195606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 23:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1W2o8vTh;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b2/F19og
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34CE261010;
	Fri, 18 Dec 2026 23:48:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kre8oh9McSk5; Fri, 18 Dec 2026 23:48:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 595C66100E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637725;
	b=guLVuW9aLjAVJbCyejjLxPP93N03cHdiX2x77Gs9KOkGImW7u8bnOnCFstSZmHNCoAsP
	 0yTr2PdBR57oS6+M8Kp84upPB95N9PZ17YQB/IR86pSnvUGO4OxnwVvCbTPqqlzZVDLHW
	 HugFRq1fuqNAcmCZ2+uBGBzpjApQtOPUAf9LKjxtqWDdzM5gPpS7FDAAllLCb7ldrznLE
	 DVaGmNyaT+3NGWgqW7HgqMJHq3T7Pcu3Zq3xaaL+G9hQvEuRODNq5JIb9Ls/cuZJztiyg
	 OYHlbfic4YckmZ5EWCwsYapSRxcPKw8Ao/ld1FO2GKXAV7OAEf0o7pBhDCntqFnB3UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637725;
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
	bh=U9+wbzcsJWjkJV1ceKfRYf0Ic31KgwntZ10t8VcP3tQ=;
	b=a6j+Jboer1pzKWKDPVOsohdZo1TdHCBgrArwnJawEE9dxf7vMThGnIYOdoE4sUGklTv6
	 OM6Ve+xa/d8aVvhCvpb8Arj9TA3wVdd2g3s2k+FeXuQ5HPj2JtwL3vtVur6evuqwZFjir
	 +2sXBXHlqx3yhXH+y2yXrKU/rldYEihFkvoMSL8wxFe9ql7EDx5KaqbEkoLbCJ+92yAW2
	 +H82cUR6RpOqjDNHUY8zVNAp8otmvIBDZ7JaOHOITuv1F+IuMBhbXy9F//WcbevD4JEjR
	 ax4SrmfGyDadlsIIegGScg28GE5YVlPGsT45Vfv+qDta1UJOqKuWoLvdbrAI9o9t55Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797637725;
	bh=U9+wbzcsJWjkJV1ceKfRYf0Ic31KgwntZ10t8VcP3tQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1W2o8vThVn+T8EHI7fUoRXx7eYyB67qmttcraMEEcBqqfphVRxENL6uMy+bgTsWv4
	 ZnQVO3eTbE1sRXD1jgN6qcJUt2dygOzyCy07p4kI7lBKfsYd/lhAtyTn+CY6jE0Tyf
	 GoSqoNCwGYfKOp28Qq+TcIcBO24VLxECf/VjOypi7UG+sYQKxqCdLh13kv7xaHTyN4
	 B8/l2jvuJ7iYi4WxjdKM7nfkpbQ08VyX3w5jmVzC7c1L6qnd8W0nDOH/ptwvg+sE6b
	 +SJMmgUwXThS2R0Zt5Gv2p+DRP4PdhJbaUdfuK51LCGgs72ycPzSMLAInY5ly7Iwa8
	 HXKODK+VpXFWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 595C66100E;
	Fri, 18 Dec 2026 23:48:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 36BD930A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:48:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1C12E40CCF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:48:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZnOBVh8JS2BK for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 23:48:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D72840CBC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.18;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=b2/F19og
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D72840CBC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797637721; x=1829173721;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=U9+wbzcsJWjkJV1ceKfRYf0Ic31KgwntZ10t8VcP3tQ=;
 b=b2/F19ogYd0R9EGV8weI4rzt8hkjWk9CYbCB4wtogTiKA7WIc6zU/tm0
 /dUAv8wpIzccgrgcpqEVdRx1uNKKSKfRvTLnZn/4L1hhEO+Gv0Bg7e7en
 R2Gfq8uO0s/Ki5c0MbJd5gUdesW8Wsu5cZQWzO9BMo0V3ccQBVftklEo3
 v2fjsV1xGPRWs/2P6Im7VVpS0xoL0OhFzKtS+ZxspeHkK0GzyxcOnSM7x
 N/eHCQy19BMzp5hZtfLLmaR/WZuyVQDuqsTEM+LJAnBCCnQOljY6VOHdi
 E0kYlcMOaTA+QuP65D9vSozAy8mCzFvKfPX0xOcXuCE1oipweDbZjDGya A==;
X-CSE-ConnectionGUID: OiLYtdzMREuh7WWGrQu2Tg==
X-CSE-MsgGUID: BiST78P0QeaTM7w/c0kZvg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6823385"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6823385"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 15:48:38 -0800
X-CSE-ConnectionGUID: kkDMih4uSCmTq33bVHktCg==
X-CSE-MsgGUID: GTScDMSVQGuxi3efZH7s2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18285572"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 15:48:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:48:37 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:48:37 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:48:35 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MW3PR11MB4553.namprd11.prod.outlook.com (2603:10b6:303:2c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 23:48:28 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:48:28 +0000
Message-ID: <4d918a0e-2ffb-402a-959a-0485b188bea4@intel.com>
Date: Fri, 18 Dec 2026 15:48:22 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] idpf: report Rx overflow and length drops again
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, "Soheil Hassas Yeganeh
 (Anthropic)" <soheil.kdev@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, "David S. Miller"
 <davem@davemloft.net>, <netdev@vger.kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, "Tantilov, Emil S" <emil.s.tantilov@intel.com>
References: <20261126-b4-idpf-rx-drop-stats-v1-1-ac492e92faa7@gmail.com>
 <38ff7d07-08b2-4a26-9781-5cb58d794847@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <38ff7d07-08b2-4a26-9781-5cb58d794847@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0228.namprd04.prod.outlook.com
 (2603:10b6:303:87::23) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MW3PR11MB4553:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a854359-6ba8-4743-ce27-08df5d61699e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|10067099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|4143699003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: fSzT/u1yVuyhhpKcSZHcs5/At6pqit9onkMKffV2SwnaS4qT1MI9XXVJ+HTkkkNtRuhT4fTLfnniuEyx0etK2WxFLRtkIETzwxWAH53KWeThTff7j+7zLRp/62xh5kTo0jmb/R1Zj2IJP/4+3penjVXxdv8odgdEgcCLmYHK10EtJSV+sl99/EapmjPnbfNv4xl1Do7WKS5Upv/q0b53RBV+pyDgfVNKj2wo8rAbYtapQ9ZCclG6bR4GOlT3ipCEeI3TdhGYUEiM2Zf4MqrjPdwedXvHmcmIODz5lx2mRcNmtsrjh+jqYcRrDYBCGFLv5Isp8YwBGnH6h7m8qCmeiJ3JsfzpLcOcMLwXzjbvi5oM+tvSkopqqBGSAPFVvKfL4/LQkL//efrPvBRkT6ZZ9PsA0oUzUBsqDfSj9Ife7v/3xbiyaTWFwvhkkE+5cdxFu1EJiTmXkdyi2BaM5XKc7XnGUXy747nz9bzWAE1aaaxWcrt3u+qjqcxS9YRqDFtpHB3P/LJUb/JIBoOShcs9gjFHXQrXwVMKuqJKb/1SuNvXVzG1SYDy3mMGNrJ1D00N8wvlSpXuaCwF5ZIAGctQUY16QhL4yBW85ikdg1GyWF53BKIbXokk1VeHT53E2pze4EGb1wp4N9vVIS89rZjHGZdFQ+UD++ybA2WRVVnu8BM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TDBBdDBZT3lCVS9iakovREhVV21jdDNicWZ3cmlxbGdWQm1QdGtCbGRJLzJX?=
 =?utf-8?B?WWhFUXNPQjVuK1ZzMUZCYWQ0aTVyTElZc1N2cFk1b3NsT2xYQmZFaTlJL04y?=
 =?utf-8?B?ZTdGWmVhOStXWjRzTnBBWERMd0w4MzlJSUxvbDNtd0phME45OG1yZkh2NXpW?=
 =?utf-8?B?WjMxamV5bWxOalQ4aFBJbkZBdkNMTUI5MXc5ZTZhRkVGcU1HRUlubEt6TkJk?=
 =?utf-8?B?QjgwTmdwNGMzVkFGRWlvL2x0b0dkenI2YXVMNWVRbVpNMlo2TE91OHJzblVh?=
 =?utf-8?B?bVJnLytaeE00clJEQnpraVVyajhjRUlKWkdJSkxNQTd4STVKQlNwaUlEc0pL?=
 =?utf-8?B?RzY1RDcrYlBXdy9oVTBXZEk2cHgvelRudjR4Ymw5OFk0Q2YrRk5UK3cwOHh0?=
 =?utf-8?B?TnF0aFNnSmQ4WmVmOWRyTVRYL1lqWTV5RHVxWHBiMFhRLzczTGY2bHlqbVNW?=
 =?utf-8?B?TkpSdFBvVjhRc0lSMm1SS3RYRlpNNlk0QkwrZDRxUFZDZXNxZzh3WHpnZHVx?=
 =?utf-8?B?QlVyQ2llWnJoMzFJZmxWdUJlTGN6Z0pZdnh3emt1eWxRUEdVcGJKNzBoOTNF?=
 =?utf-8?B?ckhsenBvYmF4SDBQREFpR0RNMEVtaWxQWStvMDVOVmVOTHB4dnJ0M1E5dzQ0?=
 =?utf-8?B?WFBCMWtMTTJNUnpuMkRPTVNycDNoMXovemFLT0xnMy9ab0VKNFhnajI4KzdP?=
 =?utf-8?B?ZHp1am9uUW9IZS9sNFo3ZlZlU0FDbG5lWitPZXA3MTQwS3Z3SEZYNWpFNmh1?=
 =?utf-8?B?dWlQNjNHcU93dmNNbFZnU2VIb0JRb2NCQ3VtTThid1pvekVXK0VmNG5iNEho?=
 =?utf-8?B?WjN3T052aU8wK0NhZU8reHgraktYL29zWDVmd01FWDVCZkxsTityN0pld2tr?=
 =?utf-8?B?OHhDT09CRjlPYUtvTWM3M285c2JaaEhzbWtCY0JHcHcrV2k3dXRMci9GK0t5?=
 =?utf-8?B?MldUUzQzWWQzSFBKcVhSU0pmMEQvMkJ4dTVpL3FjdFJSK2MrWTFJcVJGbjVY?=
 =?utf-8?B?S1VETyszSmRTOEwxOFc0RjA5SG9lTXRseXZEVmFrYW5KNys5UWh5RS9QdTZM?=
 =?utf-8?B?VngzQXF1a0cxc05xa1JUWndBbW0vZlArR1hWODlMVEg5Z1pCVndERjYvZzVU?=
 =?utf-8?B?MzBlZHBRNmIxelRFY0NCVVozN1MrdFJ3cm9TMXVROW0xYmtEekRrQytoV1JN?=
 =?utf-8?B?dnp6QUhSOG0zNFRrOVYwK1FpUzgzTXNnZEY4bUdmRTdiYjZvSTVFMklqSjdm?=
 =?utf-8?B?WHBpOTNvTzVnSnFOaThTZXh6TzVmb3QrUHZFSjNFZHE4ODU4d2dITHhQVEpk?=
 =?utf-8?B?YXRFMUVRZXlpclk2QkZxb1M2bVRMQTl0TjMrTldzSEJCbWpwNzdJSWIrT0R0?=
 =?utf-8?B?amRTWUNDUSt5UkJpZUM2cUErMC9haVdMbktiU3BtYk1LVjN5NWJESFloTGRr?=
 =?utf-8?B?UlhROFpjOEdKUjh6WXJZMzZFZnFHU1JzWFBZcXptKy9ZMXNES0NYRXRoeExL?=
 =?utf-8?B?QUs3b2l5YjhRNmZJaFZBV3lIdWE5ZkFEMUsxTjIxQnJLMEFuTGdwTUE0VTBO?=
 =?utf-8?B?aEpCVnRidjVlRUNsZXBBM1ZsRU85ZEhHdlpyK1ZrSDA4dGJ5WDFGaGdKeG85?=
 =?utf-8?B?NW9Zd205dWlTNnAxY0JhalF4QTJBanpDbjBSb1JxNkJGRjVvL3dFckx6WkVI?=
 =?utf-8?B?cHZxdCtFSDg0bjRBSTV0ZXhqWVlnYWNweFFWTjBRbUlpZHJESExnWncxaWor?=
 =?utf-8?B?TzBQMzFWNWlKbWhOSDNMcFVkQmxUYUoweG1zNDlJQmZUZ0RxZTNqVnorMUln?=
 =?utf-8?B?TWczbm1ubFpoRU5mdHVlZkhKelhmNzFQUmZRb1VFYzRUZGxnbzhQYVVWbUwv?=
 =?utf-8?B?M2x0NStFVnhld05oeSszTTE1OHB5VTl5S2xld29mcS9XSWFuNkg3bGUweVdD?=
 =?utf-8?B?S1p2b3cwcTgvN2dIYTczNWhJL2JvSGx2MGhJK2NWQjBsYXRsYW1zenFUSDRP?=
 =?utf-8?B?dFVmMTBTeGpkRTVBNHZVbXJmSmdiWk1naGtEYnhMcEdIQlozUlJHTjVSR04x?=
 =?utf-8?B?T1FQWko1OUM3MlArMzdBOEhrUlRxaVBXMGhFRHZtbWtkenN3MUNlV2ZtdXoy?=
 =?utf-8?B?QjBSKzROS3RjeVoreDhHN21ZVFdScXRZZU8vVE1HSjV2WGVvckNjR0tjaHZY?=
 =?utf-8?B?MkFVRGVZNmEvUEdER1lHK1BpdUY2b20rS1pTWWsyRkdKU2d4b29ZRDUvNDNU?=
 =?utf-8?B?NDR1RjdMdFo2U3VabllScnRmRjYxbldud3RKb3hKdGMvc0JVekw0SXgvdldP?=
 =?utf-8?B?empCMTJEb2ZFdDUxZXV2eWM3NFJHaW9XeGR6WGozT2FWRjlYYVFjaVptSUdV?=
 =?utf-8?Q?ED7I06XyzA+sa6vM=3D?=
X-Exchange-RoutingPolicyChecked: JZsI/M7RX4CPE6LnAT4ed2Id6+VRsDruHfK+R4LsThlkstOXqZMEt/YXFwaQ2WNuo6VeITgu0bzP5IRK9UfnCxep3nlngXJqarK1YWsAQM7vN4sVKvzX5VjHFAHClHrjWhEdE/0RuWiTU2crU5hXlQKryvpN/a3BZy7Jeeo/w8W+uYlXfxIHLYZ767VK5v6LSEcw8qESqsK1sw1+LTifmMDAtjnL3K8tmzAO7y4P1cwTAwwOiPfv1ZKOLqiRQhhDd0df0RTJyXyH6a9V+Fq+UzwjRA/p0lpR4qfXN5r68wS2fpQwP/O/ev1Hn/eY6wbzvsVNr58jsDOHMpoLFDFDnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a854359-6ba8-4743-ce27-08df5d61699e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:48:27.9283 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0knT+rRpLM8Ci3Cfda78P6TlVXrlW4VO+4elRfPS9M005pT0xvDHWvhgDX7CahtQ3NoqWbqKB+WyzzMtaA5ifwVOKAOiAFgMHtjJPOfbNQo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4553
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/2026 9:25 PM, Przemek Kitszel wrote:
> On 11/26/26 3:34 AM, Soheil Hassas Yeganeh (Anthropic) wrote:
>> Commit 43b67308df98 ("idpf: refactor remaining virtchnl messages")
>> started copying rx_errors from the VIRTCHNL2_OP_GET_STATS reply, but
>> stopped copying rx_overflow_drop and rx_invalid_frame_length. Since
>> v6.9, rx_over_errors and rx_length_errors are always 0.
>>
>> Add them back. Leave rx_errors and rx_dropped as they are: virtchnl2.h
>> does not say whether the device already includes these drops in them.
>>
>> Tested in a QEMU guest whose kernel was modified to carry a test-only
>> emulation of the device that sets both fields: the counters read 0
>> without this patch and the set values with it. Not tested on hardware,
>> and no selftests were run. A kprobe on one machine (x86_64, 6.18-based
>> kernel) showed both fields of the reply at 0, so we have not observed
>> a drop that went unreported.
>>
>> Found by an LLM reading the stats code while we were debugging Rx loss
>> on machines in real use.
>>
>> Fixes: 43b67308df98 ("idpf: refactor remaining virtchnl messages")
>> Signed-off-by: Soheil Hassas Yeganeh (Anthropic) <soheil.kdev@gmail.com>
> 
> This is indeed adhering to the spec, per comment above struct
> rtnl_link_stats64. And you have correctly picked offending commit.
> There is also almost no risk, as you only bring back two specialized
> error counters, leaving the total rx err counter as is.
> 
> Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

Hi Soheil,

Could you collect the ack and resend targeting net?

Thanks,
Tony
