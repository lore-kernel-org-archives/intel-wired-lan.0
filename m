Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CA8606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 08:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yqesST3c;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZNvXqa7M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB2EC40602;
	Mon, 28 Dec 2026 08:27:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gW4c9rmkQeAb; Mon, 28 Dec 2026 08:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A74EF405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798446457;
	b=DgjHgv/JOSZlsEPJeinv+ibyhzSOwoLOuwiKt3u98P16rB5hBFCtG87Lv0Aw0skkXe8C
	 XSU8mcKSLiNlhCju9pjaGlk8iTdtD8ESBsr33zad9iOvIxjl+WvNRjQCt0/Svwkt5lqR5
	 aD7t5lMfoscPZ+JLFjUgT15uPAfkPjY6jeyQLp3aMRZIyP7+p4VBMCd1n5ciornQK/kCD
	 TIyTitZGCLX/qrZRBUL85Fv7/yz7nSdmffL0D+3AVYevVManiAG7rdXpJv3ohfgeGL4wy
	 hh6O2rRlswa/MMqxFANbwG6s5HphqHXLlHEkWUAV7jip2D94Aiuj50igyohzHecUHNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798446457;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Content-Type:Message-ID:Date:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=qorwmQ38f1U4/mRv7gzcdaxxKvxEl9QtTdrelOPqDlY=;
	b=a8JnVuW4sFVzC5hb/4qADfv544eSfu++8dQ7dh/6TBiPyIeAuJbFvZMnFq5+1N9GFA/N
	 cN89m7pBIG55a/keGDR7ojoROz+Qbp6ukYxOZ9Rj7LvQGoyaCC/adQGZRotlHPNFWXnKX
	 /BAc1cffXD1nerRCrieWTjjPfwueaS1BcCfk0D3L3BHMCbBeOCNEVJWIW16WA2qhChPZj
	 WGGPrUHs0OJAyU6Ya9bYWQTRgkdJydLxO8Owu+PWH8CkzX2v9GvCalXZBMZBtn07V7ppS
	 yvKHpJwdU+LZ/W2S4KtUTXFOxEXjA57aHa2yBaRkx9PsooPZ322WmHz4Pl+geT07rYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798446457;
	bh=qorwmQ38f1U4/mRv7gzcdaxxKvxEl9QtTdrelOPqDlY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yqesST3c+QloJbYbbTceqqx6SND1PEgfPdVnShlTUii0Uio9uQnOC5SiojnQKCBvZ
	 boJqXKEnlH67gvD4Xf1FUsP8439Rdc2Jn98RpWEZ8ShN9l+sj1jgusGFHJREDcSQb/
	 vPqxEWp9kZ2rkpXnfLh93aP4ay5OeL9LSX6c3Udq2rDLygTMCg8jFB/Aqkbx/POmcc
	 1Ie8NsGH49uHy10BlaBZBDi2X7qCGFZnzvLcjb33vt6C2SyDk3Evy59txxasF9HZsH
	 6OFw8/TcleYe5RW3bdaW98OoRvyuCbUjmUt0qmo74YQzrCEGZ/fnFPIgvtGozmF6rz
	 m43UsqB1LdpMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A74EF405E2;
	Mon, 28 Dec 2026 08:27:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E2C9D1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:27:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 740A48085A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CoSVgIrPmHT5 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 08:27:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D01B980859
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ZNvXqa7M
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D01B980859
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798446455; x=1829982455;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=qorwmQ38f1U4/mRv7gzcdaxxKvxEl9QtTdrelOPqDlY=;
 b=ZNvXqa7MzUJsyKvfI2/12mvLbV3Yor+/Hxq7qB36fzZvJZXKZX0ukN0u
 iVNVTx3vmjPDm/avg2FFHI+7rVe49WjORjONJMRLw4zp68X8c9+Y62Wwr
 sAQll4+yqVu1Rakd2K71pnmLDYy10qUvIDfTKMdppES+mUtIRoB0TN6+F
 FnrHtS0T3Bmm/Uk67HSWY8fs/RXjdr/88Vxh+0MaJGtPrFeKMgtuze4d1
 XLd47p4a9I7ccE9JuJHKCX9wHnjK/+CST8RZfJ01TQRU+rozvdcnTtmHf
 FKkPCMQkQY70s+XzvXWGlOXtdBwUPBMx+lMQKIL/xGX7z4ntIaVU4f4Jl w==;
X-CSE-ConnectionGUID: XTdFx+1jRICL6gMqrZDmXA==
X-CSE-MsgGUID: F0j9asXNQdOPhQ44XLirTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7325106"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7325106"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 00:27:33 -0800
X-CSE-ConnectionGUID: ZsdcsyszQkarRZliLqa8QA==
X-CSE-MsgGUID: RztusVWoSKmKY2V39znjQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="11757817"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 00:27:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 00:27:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 00:27:32 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.59)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 00:27:32 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by DM3PPF341F90799.namprd11.prod.outlook.com (2603:10b6:f:fc00::f19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 08:27:28 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Mon, 28 Dec 2026
 08:27:28 +0000
Content-Type: multipart/mixed; boundary="------------S6ShKGVF2zYh7sONFnzZ0wm6"
Message-ID: <d6eb92ce-62e8-49bc-b1a7-c247a08d34bc@intel.com>
Date: Mon, 28 Dec 2026 10:27:23 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: igc: I226-V does not wake from S5, PHPM D3 link-disable bits
 never cleared
To: Andy Staples <andy.staples@live.com>, <dev@mser.at>
CC: <intel-wired-lan@lists.osuosl.org>
References: <179248925768.53035.1880576110074374844@mser.at>
 <CO6PR05MB7793741617B23C2386AE0D54F326A@CO6PR05MB7793.namprd05.prod.outlook.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <CO6PR05MB7793741617B23C2386AE0D54F326A@CO6PR05MB7793.namprd05.prod.outlook.com>
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|DM3PPF341F90799:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eb9c10f-5c4c-4110-eeba-08df64bc6892
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|6049299003|261223233116899003|1800799024|5023799004|11063799006|4143699003|56012099006|6133799003|4053099003|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261022115727099003|261022075727099003|261022105027099003|261021135927099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: XGsxSrpx8BALQ3FfBup7IiAXkgUxnNG268pJCaieLQo7D19L2eThi5GNXKtRxEI42SShbGftPO1jbh2yqecf741pkO74cYpnTSYkPuoEbmCJF8bp8tdNe6boJGFkUjWOpNIhDlJzRHhNY4HXrQl4lz24pFX2wLaRtbGVGDwAGtqa5yXLzMya9PzAdJBzHHrVOkPFr0tIHt6TtTaG0kBhAHN4By0bN8NY+HYiua1RUjh91tFgzPsK2rVUvXzQDMK9lGZkAH7xvf48BqrK3YPpqJa5RHkKjCTzJeXjIvgnUdDIvBrPwURKWBkNbLD0gIOn/ZlUZ6q7SdRxViW4vTbclJu6VE59p+wkxS9cI6yqPXkeu0g+QxyS4yeJ0uoVz8HJen2Ura9iOmRxb/bEMm5tXVXMeBossbDnc22Jdr5yvCNfHV+kD4+GKsn0b3XX3FCTUrrM1rOVTXricujSzDLcwzF9YCdi0uas2/fRnkw1vEQtC2P060//ayFRxW4WFfl3lhGL80tsRj3Y4yS3N0InKjaPhTxIjleITXf5pXKupj1lRNhzQJLiU/a50JFf5KNTRIYdKybuTjYNFY80RPKCybUbhLZR5gPr8I4wliZLjGe0rPVThUNh3f8lH0QJQQrnmIGClvCNgEqP/Bc3kLAm2BPBdAwLrCQGsrNa5QqVHSw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(6049299003)(261223233116899003)(1800799024)(5023799004)(11063799006)(4143699003)(56012099006)(6133799003)(4053099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHRIOFlWUnRwdzcrNE5YOXJ1Z0F3YUpPVzdrUG9mWm9FT2RqSHlIMFpoZXZ5?=
 =?utf-8?B?eGc2UkY3dG40Q2VzeCtUbk1WQ0EzR0RBRzlJZ3lDU0VGMGlsY1BmZVRxZ0R1?=
 =?utf-8?B?ZEU1NUlWdElja1oxVFVzLzVKWU16ZzhTVmdiTEVSYk56MWhIQ1RBSlI3V0Iv?=
 =?utf-8?B?VlpJcTM3OGlTajRhQ3RLNWpPYktuUkhpZmQ2M0c4akpLbU5xbHJ6RXNUeGtV?=
 =?utf-8?B?Um93alV0RU0ySnVkZG1zMHNUUTBaUWluRzJHNzRjbFVMTG9ScDJOSDdKSC9V?=
 =?utf-8?B?ck8wc1pmcERSSVpYd0ovUXFTWjRJUDFZaDRVbjRFbUwzbGhBUFFkVDVrMXFL?=
 =?utf-8?B?VnoxMEx0Q2ZMNDBLZUZUdXNUQk13cUg3VDBIeit2bEtPOUZGd0RMc2xSVUFl?=
 =?utf-8?B?V2tmQUNSeTFHdVlwRTdaT2tWdDZoelFBT2s4VEw5eHBCZUFucTFPMTAzcElV?=
 =?utf-8?B?bm9sbmZoOVNOSm1SeitTcnJ1ZDVQSytGbXl5WTlSd1NsS1NEWHRJOFNvZ1pw?=
 =?utf-8?B?ZHpWb0RMTDViUVpkaWZpUktvWE1SRlFPQ1RJc0dpSVJDSlBWWlRTR2I4ZkFL?=
 =?utf-8?B?NTBGK2V6Wlk1VGltNGlyanlnMjdEcGw3NXJaOEN3cFhUemNMZmZoV1h3UGt3?=
 =?utf-8?B?ZmVBL0VtcFJDK0xaNDZjQ2tnSXVySTBwWkcwWUNrbUM5TUEwUEtJYVBHK0Fo?=
 =?utf-8?B?d3l4SlYyUGNmdXBwQVZ5dHNiV3NJT2xQOHpJOCtmTWZ5bEZQVDZPWVZlNFND?=
 =?utf-8?B?TnlkQ1cxMFNLTFRRZGxtQ1laRWcrSWZJeEFYUmVTR0VDSFZXVE1RWSs5TWQy?=
 =?utf-8?B?eDBvZ000dHhGamt5OWtDQjRLL2lKRDJPTXNHb3dqZDkxc1h4STdEZFk3bmVV?=
 =?utf-8?B?QUd1L2lPT3NOUXBoWTdVbW5HeDFPdWZ4alF2b1grQzZPWXRFcWxlcUdtTVRo?=
 =?utf-8?B?b09zbnJrRUxUeG1qdXhIUk1rRi91TUxMU3MzRHd3dEh4WFdGZUxGQUtCV1V5?=
 =?utf-8?B?NDNOVWg4UnE4RU9lS2taM3JHRzJpQXI3cktKbElaMnI5aWZpdUEvNmpNaXhT?=
 =?utf-8?B?STc4ZW9CZlAwNDhQWEdxY3hWYkdheG9oRnZWUnVOT2Z6SFEvbThraWV6RHhJ?=
 =?utf-8?B?TjV6SnJNeVlVZFFKK1lzMlk1OVNkK2hFUUlKa1RnREJqb3E4ZGdyVzZqQjF0?=
 =?utf-8?B?dlkwNWtJbVVlelE1M3hlUnY1ZG9pZmlWTXpSVlJYZ2lMVld0TWlyN2pHOXp6?=
 =?utf-8?B?SmFOeWsyQXU4RkhJa1RZS2NZNFI3VDJKQklrY1NBUnBLdGdDRjc1QWsrVi84?=
 =?utf-8?B?dUdkVm9UYjNGWGh2ejF6NHprTlJoZjlWODZtVjhxUXVVSFRSYmgxZzJqTklj?=
 =?utf-8?B?cjZka0V1Q252QkFscDd2aXFONHptNE9RTGZrVTJraVFsWktCWTEvRUZkQTAv?=
 =?utf-8?B?eDRMSGQzV3BRQTFORzJaSGYwVG9QYjN4bzdoN085dDRIRS9aQm8vRXNRVUMr?=
 =?utf-8?B?Zksvcm9yMS9takdUTUVRSnlwZllMRlUraDZUQVBVa29Pc3Jpd21yL0RjRjRU?=
 =?utf-8?B?akVUTkFsdlNKZUpreFhBdTd3ZWxHS1JuV3ZYRTllQ1FDbEtHUS9ybTdwbTZU?=
 =?utf-8?B?bDZoS1FxcDZNM3RIc3hFbEdUaTZwNk9XVnJpYWtRYitWWFlFdmRpL3VERGRk?=
 =?utf-8?B?S0lDaEVNbkpYejQ2elZ3WU9RdlUxV05XUjFGSTVDc1hPOU5RQTBYVVAxa28r?=
 =?utf-8?B?QnFQbGlCT1drRW03dys5T2I4WWJXYjZIK0JsZDFUMzE0SytnT3pFU1h3UXBH?=
 =?utf-8?B?VFpYTjdiZnpubUdKUHVBZzNSQ0VuSDhVbjlvN09FalF0MG1WRTk4aTU4am84?=
 =?utf-8?B?d1BuRFJSbnV1NlB6Z3NVME5NYVlac3dhQkttcTdRMmZCNTZMY0Nrd0RUS3Ey?=
 =?utf-8?B?N1p5alhnUllXZmxFMlRXU2Rmd3FhUzhVT2VySjAyMkZzNENzS240VlIvbDhp?=
 =?utf-8?B?MUkvOFdRR0poUk93cVRRNWkvK0tpcWUxamEzdk1sektPVWRmWm5OVXlBeXJL?=
 =?utf-8?B?R0w2SHdHSHA1L2lJVy8xZ0VYSHpVQ0RWQUQwR0U5VWhIQzcvYTcrK3V5YStD?=
 =?utf-8?B?QlVBRTBlRTJiSnV6b2ZpNjgxUjUyZjNaOXdNb1BlQ0FVaWtSeDVOMkVpYTJa?=
 =?utf-8?B?dklOZGRiN1UzV0FaYmw4U1N1VzVOTVhsVmt0NWwzU1kzZDdXNGtNMFNYR0hQ?=
 =?utf-8?B?UjFMNHFDeTVORmVQUkQ5YjZST3JZaUROODhhM1g5NjJQVHVhRUFpaTd3Z2ds?=
 =?utf-8?B?TG9mRlV4YjlMTmZXenNoaXVXYVFkUjd6ZXRNcEUyaFNBNjNoMlpENkFId3dx?=
 =?utf-8?Q?lBGvhjAnLgH/31lg=3D?=
X-Exchange-RoutingPolicyChecked: As8edfv+34N3KT/PS/uBYnTDpC6RU2riyJXYLEdtJeOUgX9efSR+o/uPUgl207o7IEvHGG7Ny4Y5celTrBTh7fwrC9TpyyqiT18YQ4DXomeiN9TiIUAtUxwcvGYCUdX+yeqWcB7ITGcoPfJDJzB+ulQmB20WpQzM79bEM5GcRdJobdIt1x7dkiS7VSdh/xx6E0Wcl7nAkBq55tIQ2HdkK+s0RnSYbPZJFC05aBYz6uYM6i+gpes02Iud6XgXaGFC64T7tDpuyVD8eQhRrOKJpo5Ezf+4HbT/vp8/I/7TU70Cq4RZ+izUKiDKOjDvwyc0lJJ2IG4tCXQT8GhC2RJsUA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eb9c10f-5c4c-4110-eeba-08df64bc6892
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 08:27:28.3902 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gmeJDQYnUi61b3kk/vGhrd0CKIWv8RIG0hdXkdfwBB/PCnG456pPH7eJ3UYmf8yiR3rInInPHm+nKKftlDmqyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF341F90799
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------S6ShKGVF2zYh7sONFnzZ0wm6
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 24/12/2026 17:10, Andy Staples wrote:
> Hi Michael, Dima,
> 
> I hit the same problem on an I225-V, also with a link partner that does not
> link at 10 Mbps. Allowing 100 Mbps in D3 fixes it here.
> 
> Hardware and software:
> - Board: ASUS ROG STRIX X670E-E GAMING WIFI, BIOS 4003
> - NIC: Intel I225-V [8086:15f3] rev 03, subsystem 1043:87d2
> - NVM: 1082:8770
> - Kernel: 7.4.0 (CachyOS, igc source identical to mainline v7.4)
> - Link partner: 10G/multi-gig port of a NETGEAR GS110EMX, 2500 Mbps link.
>    Netgear lists that port as 100M/1G/2.5G/5G/10G, without 10M.
> 
> With the stock driver:
> - ethtool shows "Wake-on: g", ErP is disabled and PCIe wake is enabled in
>    the BIOS.
> - In S3 the port LEDs are off and a magic packet does not wake the machine.
>    A capture while awake shows that the packet arrives.
> - With only 10baseT/Full advertised (ethtool -s eno1 advertise 0x002),
>    there is no link after 15 seconds.
> 
> I then built igc with the attached change, which clears only DIS_100_D3 
> when
> magic packet wake is armed. A debug print in __igc_shutdown() and one in
> __igc_resume() showed:
> 
>    PHPM before 0x00045288, after 0x00045088
>    WUS on resume 0x00000002
> 
> With this change the machine wakes from both S3 and S5 with a magic packet,
> and the link comes back at 2500 Mbps.
> 
> What I have not tested: a link partner that supports 10 Mbps, S5 wake with
> the stock driver, and the actual link speed during sleep.
> 
> The same change was reported to work on an I226-V:
> https://github.com/ublue-os/bazzite/issues/6270
> 
> Is a driver fix for this still planned? I can test patches on this I225-V.
> 
> An AI assistant (Claude) helped me analyze this, write the change and draft
> this email. I ran the tests on my machine myself. The attached diff is what
> I'm running now.
> 
> Thanks,
> Andy


Hi Andy,
Thank you for looking into this and for confirming the fix both on I225 
and I226.

There are two ways to approach this. One is to always allow 100M in 
low-power (your patch). This is sometimes frowned upon by users whose 
configuration does support 10M, and they prefer 10M as in some scenarios 
it consumes less power than 100M.

The other possibility is to check the actual link capabilities during 
suspend, and configure PHPM to disable or enable 100M in D3, based on 
whether the link partner supports it.

I'm attaching a patch where I attempted to implement option #2. Could 
you please let me know if your issue is resolved with this patch as 
well? (instead, not in addition to your patch)

In our local testing it behaved as expected both with partners capable 
of 10Mbps and those that only do 100Mbps, but it is always good to check 
on more configurations.

--Dima
--------------S6ShKGVF2zYh7sONFnzZ0wm6
Content-Type: text/plain; charset=UTF-8;
 name="0001-igc-avoid-10M-wake-failure-on-unsupported-switch-links_v2.patch"
Content-Disposition: attachment;
	filename*0="0001-igc-avoid-10M-wake-failure-on-unsupported-switch-links_";
	filename*1="v2.patch"
Content-Transfer-Encoding: base64

RnJvbTogRGltYSBSdWluc2tpeSA8ZGltYS5ydWluc2tpeUBpbnRlbC5jb20+ClN1YmplY3Q6IFtQ
QVRDSCB2Ml0gaWdjOiBhdm9pZCAxME0gd2FrZSBmYWlsdXJlIG9uIHVuc3VwcG9ydGVkIHN3aXRj
aCBsaW5rcwoKUXVlcnkgUEhZIDEwIE1icHMgc3VwcG9ydCBvZiB0aGUgZGV2aWNlIGFuZCB0aGUg
bGluayBwYXJ0bmVyIGR1cmluZyB0aGUKc3VzcGVuZCBmbG93LiBDbGVhciB0aGUgImRpc2FibGUg
MTAwTSBpbiBEMyIgYml0IGlmIDEwTWJwcyBzcGVlZCBpcyBub3QKc3VwcG9ydGVkIG9uIHRoZSBs
aW5rLgoKU2lnbmVkLW9mZi1ieTogRGltYSBSdWluc2tpeSA8ZGltYS5ydWluc2tpeUBpbnRlbC5j
b20+Ci0tLQogZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnY19tYWluLmMgfCA1MiAr
KysrKysrKysrKysrKysrKysrKystLQogZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2ln
Y19yZWdzLmggfCAgMyArKwogMiBmaWxlcyBjaGFuZ2VkLCA1MiBpbnNlcnRpb25zKCspLCAzIGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9p
Z2NfbWFpbi5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnY19tYWluLmMKaW5k
ZXggNzI4ZDdjYS4uODcwMDljYyAxMDA2NDQKLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50
ZWwvaWdjL2lnY19tYWluLmMKKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2ln
Y19tYWluLmMKQEAgLTc0MTYsNiArNzQxNiw1MCBAQCBzdGF0aWMgdm9pZCBpZ2NfcmVtb3ZlKHN0
cnVjdCBwY2lfZGV2ICpwZGV2KQogCXBjaV9kaXNhYmxlX2RldmljZShwZGV2KTsKIH0KIAorc3Rh
dGljIGJvb2wgaWdjX3BoeV9zdXBwb3J0c18xMG1icHMoc3RydWN0IGlnY19odyAqaHcpCit7CisJ
dTE2IHN0YXR1cywgYW5lZ19hZHYsIGxwX2FiaWxpdHk7CisJczMyIHJldF92YWw7CisKKwlyZXRf
dmFsID0gaHctPnBoeS5vcHMucmVhZF9yZWcoaHcsIFBIWV9TVEFUVVMsICZzdGF0dXMpOworCWlm
IChyZXRfdmFsKQorCQlyZXR1cm4gZmFsc2U7CisKKwlyZXRfdmFsID0gaHctPnBoeS5vcHMucmVh
ZF9yZWcoaHcsIFBIWV9TVEFUVVMsICZzdGF0dXMpOworCWlmIChyZXRfdmFsKQorCQlyZXR1cm4g
ZmFsc2U7CisKKwlpZiAoIShzdGF0dXMgJiBNSUlfU1JfQVVUT05FR19DT01QTEVURSkpCisJCXJl
dHVybiBmYWxzZTsKKworCXJldF92YWwgPSBody0+cGh5Lm9wcy5yZWFkX3JlZyhodywgUEhZX0FV
VE9ORUdfQURWLCAmYW5lZ19hZHYpOworCWlmIChyZXRfdmFsKQorCQlyZXR1cm4gZmFsc2U7CisK
KwlyZXRfdmFsID0gaHctPnBoeS5vcHMucmVhZF9yZWcoaHcsIFBIWV9MUF9BQklMSVRZLCAmbHBf
YWJpbGl0eSk7CisJaWYgKHJldF92YWwpCisJCXJldHVybiBmYWxzZTsKKworCXJldHVybiAhISgo
YW5lZ19hZHYgJiBscF9hYmlsaXR5KSAmCisJCSAoTldBWV9BUl8xMFRfSERfQ0FQUyB8IE5XQVlf
QVJfMTBUX0ZEX0NBUFMpKTsKK30KKworc3RhdGljIHZvaWQgaWdjX2NvbmZpZ3VyZV9sb3dfcG93
ZXJfbGlua191cChzdHJ1Y3QgaWdjX2h3ICpodywKKwkJCQkJICAgIGJvb2wgc3VwcG9ydHNfMTBt
KQoreworCXUzMiBwaHBtOworCisJcGhwbSA9IHJkMzIoSUdDX0kyMjVfUEhQTSk7CisJcGhwbSB8
PSBJR0NfSTIyNV9QSFBNX0RJU18xMDAwX0QzIHwgSUdDX0kyMjVfUEhQTV9ESVNfMjUwMF9EMzsK
KworCWlmIChzdXBwb3J0c18xMG0pCisJCXBocG0gfD0gSUdDX0kyMjVfUEhQTV9ESVNfMTAwX0Qz
OworCWVsc2UKKwkJcGhwbSAmPSB+SUdDX0kyMjVfUEhQTV9ESVNfMTAwX0QzOworCisJd3IzMihJ
R0NfSTIyNV9QSFBNLCBwaHBtKTsKK30KKwogc3RhdGljIGludCBfX2lnY19zaHV0ZG93bihzdHJ1
Y3QgcGNpX2RldiAqcGRldiwgYm9vbCAqZW5hYmxlX3dha2UsCiAJCQkgIGJvb2wgcnVudGltZSkK
IHsKQEAgLTc0MjQsNyArNzQ2OCw5IEBAIHN0YXRpYyBpbnQgX19pZ2Nfc2h1dGRvd24oc3RydWN0
IHBjaV9kZXYgKnBkZXYsIGJvb2wgKmVuYWJsZV93YWtlLAogCXUzMiB3dWZjID0gcnVudGltZSA/
IElHQ19XVUZDX0xOS0MgOiBhZGFwdGVyLT53b2w7CiAJc3RydWN0IGlnY19odyAqaHcgPSAmYWRh
cHRlci0+aHc7CiAJdTMyIGN0cmwsIHJjdGwsIHN0YXR1czsKLQlib29sIHdha2U7CisJYm9vbCB3
YWtlLCBzdXBwb3J0c18xMG07CisKKwlzdXBwb3J0c18xMG0gPSBpZ2NfcGh5X3N1cHBvcnRzXzEw
bWJwcyhodyk7CiAKIAlydG5sX2xvY2soKTsKIAluZXRpZl9kZXZpY2VfZGV0YWNoKG5ldGRldik7
CkBAIC03NDY3LDEwICs3NTEzLDEyIEBAIHN0YXRpYyBpbnQgX19pZ2Nfc2h1dGRvd24oc3RydWN0
IHBjaV9kZXYgKnBkZXYsIGJvb2wgKmVuYWJsZV93YWtlLAogCX0KIAogCXdha2UgPSB3dWZjIHx8
IGFkYXB0ZXItPmVuX21uZ19wdDsKLQlpZiAoIXdha2UpCisJaWYgKCF3YWtlKSB7CiAJCWlnY19w
b3dlcl9kb3duX3BoeV9jb3BwZXJfYmFzZSgmYWRhcHRlci0+aHcpOwotCWVsc2UKKwl9IGVsc2Ug
ewogCQlpZ2NfcG93ZXJfdXBfbGluayhhZGFwdGVyKTsKKwkJaWdjX2NvbmZpZ3VyZV9sb3dfcG93
ZXJfbGlua191cChodywgc3VwcG9ydHNfMTBtKTsKKwl9CiAKIAlpZiAoZW5hYmxlX3dha2UpCiAJ
CSplbmFibGVfd2FrZSA9IHdha2U7CmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pZ2MvaWdjX3JlZ3MuaCBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9pZ2Nf
cmVncy5oCmluZGV4IGYzNDNjNmIuLmRkZmZiYTggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L2V0
aGVybmV0L2ludGVsL2lnYy9pZ2NfcmVncy5oCisrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2lnYy9pZ2NfcmVncy5oCkBAIC0xNCw2ICsxNCw5IEBACiAjZGVmaW5lIElHQ19WRVQJCQkw
eDAwMDM4ICAvKiBWTEFOIEV0aGVyIFR5cGUgLSBSVyAqLwogI2RlZmluZSBJR0NfTEVEQ1RMCQkw
eDAwRTAwCSAvKiBMRUQgQ29udHJvbCAtIFJXICovCiAjZGVmaW5lIElHQ19JMjI1X1BIUE0JCTB4
MDBFMTQgIC8qIEkyMjUgUEhZIFBvd2VyIE1hbmFnZW1lbnQgKi8KKyNkZWZpbmUgSUdDX0kyMjVf
UEhQTV9ESVNfMTAwMF9EMwlCSVQoMykKKyNkZWZpbmUgSUdDX0kyMjVfUEhQTV9ESVNfMTAwX0Qz
CUJJVCg5KQorI2RlZmluZSBJR0NfSTIyNV9QSFBNX0RJU18yNTAwX0QzCUJJVCgxMikKICNkZWZp
bmUgSUdDX0dQSFlfVkVSU0lPTgkweDAwMDFFICAvKiBJMjI1IGdQSFkgRmlybXdhcmUgVmVyc2lv
biAqLwogCiAvKiBJbnRlcm5hbCBQYWNrZXQgQnVmZmVyIFNpemUgUmVnaXN0ZXJzICovCi0tIAoy
LjQzLjcK

--------------S6ShKGVF2zYh7sONFnzZ0wm6--
