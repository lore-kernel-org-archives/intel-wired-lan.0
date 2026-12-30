Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285B7606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 11:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oMDmmW27;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWcdWT3T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 014B560661;
	Wed, 30 Dec 2026 11:11:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pMxK33V0ojuY; Wed, 30 Dec 2026 11:11:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 36D32606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798629080;
	b=MgUacmshZNyLfMLRogPg299LBlQ6gkr6CS9SXXfEXDwC8Op25gK0p6IW8IO7APFY/lug
	 wlJ8vTkRwOPdTUdCUiwghr4pOu7zWLitGsCmSucGL+FkyYgm3+w5GeCEScyv6413Ur13w
	 BhkP1E6Wg6QDzWfUT25nS+Rh61WGaANcsVstdFkMONtXnZvfo9y/aTOrxn8H8zyoqKsUt
	 azxUJhq0soHJYWCRzZiDluCO3PWxsiGoLHEmjwzXediZQ1hiyGoKiGTMDCmkdmbhNDeCs
	 vGNeqnMH0cWxx0DrzCST2/rNcLRCdCVkfYt2o5jFZ2bwqE3ts9Q4tGlReIyK4n+mC3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:Content-Language:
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
	bh=w3jLmyjzRWG1QDqugJ6xV9ySgPSIFvNzbFMq+1CknuA=;
	b=B3IAQqFJBa2QfEJ85GcXzlpzMAJ+RwgGP8nlmWd4cJRzgRzCRfgwk/Nn642C8Rmw7RVy
	 PLRJflbKa8acnjHPBTyquJf3qVOzfLrqxrW3qbmX8T9ebxhVlYGHUvlRQwHFJ02b3QImW
	 dBYCH/ORybqKjmJhkEcEjKvmEkeiNf+yCmMXwozGooUZG9BmE3iolBbcU0O9CXD3K3+B6
	 hNrI9RkGENT6oa1xT5Dk2mqUxmNpwhwsTY9pt7glrtMzxVu5ueuVmsw5emylE2mierzN4
	 VJ882Sz/Bj+5l92OO+P4kLDzfaMHrPCIfWEuRW/ByGclvLDFtQ9DcvVNJcFiV94QRNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798629080;
	bh=w3jLmyjzRWG1QDqugJ6xV9ySgPSIFvNzbFMq+1CknuA=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oMDmmW272BE/ciN9ihCuzcIYID+Gku1iHPPwhjPQipVqjpWyS8pnXr2KTRrVS7ow8
	 cRsH5udO+Fz9hGGhndIfmS9Wvtn/hS/8CfbLk5lRY01NzkMXfcpexsqoMheJpDJHH2
	 bGbWUoaJZWaC1AOo6iM4v+aZydXpeXLxkICqOZpsSnhGG1IAWVyYD3UdX9L2o1NJX4
	 wAYf8GQQykRhNij8Ogcs8h5eVGmc4w14AdxcoUkk5h6fvlQYK14X5/fpTfDjdsB+0F
	 QteUVCQJjWEVXsypGIgdLug8rbbqxPw0GG+vCkfGnifqMi4ez9qVDySzjHVLtMCjaq
	 RddmOxvoQFFAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36D32606A6;
	Wed, 30 Dec 2026 11:11:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD63F106
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:11:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BEC14808C5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LtjFi9pz2f6p for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 11:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 501CC808C1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=UWcdWT3T
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 501CC808C1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798629076; x=1830165076;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=w3jLmyjzRWG1QDqugJ6xV9ySgPSIFvNzbFMq+1CknuA=;
 b=UWcdWT3ThueQC7FRwFzv1BMe8ubpX6peyb5J+2MoTukHUItsmQ8Nhd5g
 FRtFPF460NXwNM15QKM7YPMF3xjnKDZGigCVUE5Qa/Pa4B11mrPFvcfav
 +sNvGdcMiWFNCbCzEh9mlP9sziwf1BVSzuVYCW3WiGQwnqkWhXkwMVW+0
 tchDhEH+aV/rWkJOIKlplSwI2zBR+oLA8Cx74yxNUOi+L4hO2vMJXrJFT
 OUSQPl9V0cU8LmbNRKmE8qtPFggDjZ0E10cItsa+H6NKLD+FuZ52bQWu9
 9AyA7uW7X1mVP9InpUhrOTq+mIWmk6TYgkjzAp2KB30xXcXXRw+3ztIU6 A==;
X-CSE-ConnectionGUID: qw3kdmfFQCKjQu9SOThfZQ==
X-CSE-MsgGUID: qFavZ3SHSJuqx8DOopg6kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429220"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7429220"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:11:14 -0800
X-CSE-ConnectionGUID: +djiHg9ZQbinbbrrSsnZog==
X-CSE-MsgGUID: PK8VwLFgRNaEYydF4th6bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21371756"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:11:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:11:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:11:12 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.13) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:11:11 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by DSSPR11MB9618.namprd11.prod.outlook.com (2603:10b6:8:375::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 11:11:07 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Wed, 30 Dec 2026
 11:11:06 +0000
Message-ID: <14242ea4-e6c0-4211-a50b-fd068cb5ba9e@intel.com>
Date: Wed, 30 Dec 2026 13:11:02 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2] igc: enable 100Mbps link in D3 if partner is
 not 10Mbps-capable
To: <sashiko-reviews@lists.linux.dev>, <intel-wired-lan@lists.osuosl.org>
References: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
 <sashiko-outbox-292445@kernel.org>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <sashiko-outbox-292445@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|DSSPR11MB9618:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fa7b427-f26c-40be-6147-08df666599c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: C5dRgDOuqP9h5RHWTd9Ij9L96q0aUC4zQrtY8CzM7jUog4AmUp4vSziMNVDrHptSYwEmZe3OWJDFx6nUnBRr/WforfA1IOROlvWqLFPNxHj9BQcbhLNfOlIqveDjeV6BJc2ewQPWeVNX1XgQLn0wT5RQs1y3jE+LxnTThw1txJX63+YFfFrW72hQm2gi1oRFsWDXd8J7p+QYY9QQ+NbxRZdEZjvjqBhFGYSfu354r99WSABiH8GlUDwMf7Xi2KFvP2XiFd8ZnBlhOj6SlVtK9e+wasg1M9VriUfots2SRCjPcAjQUFP2UeuC9tcE2/Tv6+KYtf/kbsYR6IUVVYCf72f0WoVsGlWf2qaztNmhEjjbUKu3U1M5aTaCBUJjSlFMAKJuDRssslzLD+vEFASp5ESAIkn22kEo52TQ+hZxqaSObxxTecnThVRkaAdHP3rP6aE/AYZwIxwm7aL+sOiEgoQ6R3DBcIPj6F2SNZr867QVhlYUdKnUoHyKAnDASpry7FWGuXMG1BEeHVHiNR+5NNR47LIA11iI6VcLJipWvfSqNGKpzeUJFMsScGpgaWgL7UynjgijYmt/Zs9eSoqikPp8BcoHdHlQju8lSP/YdQgtwRdoVbxiGXZEWdsavSfXCGviQdoIWrKRVENcV3MFQkq3WIFpemLIzp9MznbwWnY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enJBZkd2bStBZmFSTGhGN2RRQ2NpMmZSVVkyQ1h2SHZiQkhSMm9zZkQ4R0Mv?=
 =?utf-8?B?NS94d1Q0em5FdExETFl2ZDM5M3diYnlyVXN0cHhCNVFLMEVMUDZYYmpnWFRp?=
 =?utf-8?B?N1EvaWxlOWRaRUwyVVh5dUNJVmIzMVR1MWRkZXNLd0VEbm1HVlFFZDUwN0hP?=
 =?utf-8?B?WFZrMk9adE5RSEFlYWVNSm91M1lPcWhRZUFTSlB4VWNxSCtCOUYwWUQ5a0Nw?=
 =?utf-8?B?YU9tNW80MVRseXVHZkhqcVlSSkJnUGV3RFM5M2xiMFRlam44ZS9WYVR2UFBW?=
 =?utf-8?B?OXgrVUlheVZQSWowVkNBU2s0Y2p1SUszV1Z3YkxBeXlSZUs5NWdzUytjNk90?=
 =?utf-8?B?N3hNSlBXVFR6NGNxSGwzZFhVQ3lYQkNtaXoxS01Za2lkdXVubjl1YzE3cVdl?=
 =?utf-8?B?Z2NORGczZG40TEZXeDU2Y1VkdzZTdUVMRG9tRnN2VStTbEwwUW5PZE5LeDVl?=
 =?utf-8?B?N3RzSU9UQXlyaWF4Z2tYWmNlYldRQjkzOGdWMlZvYnN1ZmI0M3pnMElEVm1T?=
 =?utf-8?B?UXhVUmxkMlNpbVVsMUNGcDI0cUNUS3hadjdCN1pLL1VjRzJ0bFNHMTlGMjFx?=
 =?utf-8?B?SGJ5TzJYVmRicFovNW5zNFVpUmM5eVdlK2RZSDhROWh2dnhTQlByREM3VUpL?=
 =?utf-8?B?RGxSek8zWE9tZzg5UFp1MnhtdkNkU1orR0FuR0JWbFJROTlyS3NrMlhGQXEw?=
 =?utf-8?B?cnF1ZHpKRW5obEIzQ1JEWTlYVXFiV2Nlb0s1OHA4TDgrVGxBM2NGbUR4bW43?=
 =?utf-8?B?anl4aDhEUWtXaElFTTJlaVdjTTN3eHhkM2loU0VOeGFHV0lUZUJrWU1DMHk0?=
 =?utf-8?B?dFdJU21BUjQva2tWOFVaeE9NTERrcEREdGRvS1NkaXIyU1BJRUQ1clVNV1Uv?=
 =?utf-8?B?em5DeUtXTTVTU2tQdkY5dERkL1ZRbVY4YzNxSU92bzRORnd3WmVya0QvaFM0?=
 =?utf-8?B?eStJbndCdGxDVWtRaUd5VVdqeFpsTVZvRlhMZWs1VlR4OEpxcFVHUmlGdEM3?=
 =?utf-8?B?UmZqQm9yU1pxc2ZYWWxnNUliTmpTb2dhYnNKQitsV1Rrd3Z0ZThNT3JkUEJp?=
 =?utf-8?B?VVErS1VlNVVTaVUvdlRvR0t2S0VmQUVFOHRrQkN4UFdLWWtzZFRkMUN6WEN2?=
 =?utf-8?B?SmFtaW1Cb1o3eVorSmFMVVAxd1NFU2FxU3NTWmdXVGtBWWpLVlhmdVlnaFVB?=
 =?utf-8?B?MVc3aGY3QUdWR1pDSnZoUDBxSmtHb0Ruc0xTMFBkeVZwZitydERTUDAwVWVM?=
 =?utf-8?B?WnRCeTdHQUl4ZW81L3VHTTlvQnZlWnZ0ZjduVVhhb2tjQ1lha3NpMGtxa1lz?=
 =?utf-8?B?VHJBVGIrQTRKVWtsUTNmWDFOS1pxblNCa1ppL0l3SGRTZGpnSmVTemZkWUdO?=
 =?utf-8?B?RDVlY0ZyTVNjL0pPSlA1dTFjUDk3YlhLdEtiRWxoT2ovNlJSNzB3TTRrR3M2?=
 =?utf-8?B?TnhsN25VNVJYTDZOV0tyb1hPaEw3N09zT284NEVBaVdZWW0yWndQT3VHSThk?=
 =?utf-8?B?Vjc3b2h1UkhyalQwQzErL203b3N0bVNFRkVENTREZkhmQ1BaSGg4cUJUN1lH?=
 =?utf-8?B?bnFlR252bWdZRWpRVEsxOHExNVVyaVNYeWZudlZBNUFWU0hSQXMrVkkvellu?=
 =?utf-8?B?dXVqSXdVS05iMUpUVHZGSHFnTExkQm5ob3NKSTl1Z0F6VDZaZ2pSb2UxVkpJ?=
 =?utf-8?B?VkZTN0hvTEw5d2dMOWhPSVp2UzgvTHM0ajVOVkx3d2hkeWt3L1BtVFQySVEx?=
 =?utf-8?B?ZHIzeTF5dEc2b0RLUm52Q08xdXZSQnlXaHNVbXFoaUxIR3d3R3hXZkdIbndi?=
 =?utf-8?B?VDZJS1RUNTdLVkRzeUxyeG50YVJBeEFGNlowWm44SnRoREFPaDhmQzBaNElK?=
 =?utf-8?B?UTVIdk0xd2VtMlRpTWpLOElYNjlBTGE3dFZMRnBtQ1JFbStFN0JIMWc1ZVJ2?=
 =?utf-8?B?d2ZwakltbWFzejMvekRTNmdPUGZKYUFGalNBKzFtSG9zdURhY3A4TzErMVF3?=
 =?utf-8?B?QzdzSVdWS2JIZ3lMSTByZi9ZZWZYMVB5Q0tNOStyRHFpWHFIclJEYy96MEk3?=
 =?utf-8?B?VXphT1lPY29uSmNSL0ZESXVqRWY1MUZFbE1HeGdkNzIzRUxQb3h3U0hMUEdW?=
 =?utf-8?B?UGVoYW9xYXVyTnBza2dtRlJaZG1tY053N0pjKzY0ZWp3QjRVMHNXZ0IzbFEy?=
 =?utf-8?B?SnFINThDTllXTE1SeFR2Zk1LUWtQa3NpanRxRnpiZ3BpKzNzU2p5aHRiSnll?=
 =?utf-8?B?OGxIQ3UrYXZkRERZamxkK2ZENXQ2Uko1dTBJSlo3MTg5ZWo4d1k2aFNETlJJ?=
 =?utf-8?B?amlKdmZHazlmci9qaDFLMWRPY0x6SFJCSDNlc2t1ZE5TR1RoZDIyQT09?=
X-Exchange-RoutingPolicyChecked: MtJw9PffoZQTyoqXZjvzd+MWrpWtE9zkfKe8fqivJz2FZ0LeeHCcnL+UC6/MlvToyWy9mCogMjHLtz0Dk26Mx5ee06aw1q50ohvu9OXU+xNBhMtJDMYj1dtSboP/0k826irRKzoo3jKMKghqfIHU98fbEcTYt2SISgdV7/d2tmV0JcjbOlZgzTwckjjQeLyYwQfRXxEViEluznC3KANq4IuHf7l9Rcw0jfksmOMpyEzaKFT1B9Rf2QJ4HyuG2zmcPP/6p86UGg6codk0sUPaT6C99eHUdorUGckf6av66lehbqI2P/sJAwBsYLMTe7HdjR3bPI1QE0uKTNygNIQmDA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fa7b427-f26c-40be-6147-08df666599c1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:11:06.8260 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gIN89qAOBfCBgPmSlkwu9WnxANfiVnq7zMvMfHk7kmU406DZt0wkrFEl226i53kMQDJyQuwmjc0NWeZCk1k9ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR11MB9618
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/12/2026 9:53, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> [Severity: Medium]
> Should igc_configure_low_power_link_up() unconditionally set
> IGC_I225_PHPM_DIS_1000_D3 and IGC_I225_PHPM_DIS_2500_D3?
> 
> Previously igc never wrote IGC_I225_PHPM, preserving the NVM or firmware D3
> speed policy.  Forcing those bits on breaks Wake-on-LAN on platforms whose
> NVM enables 1 Gbps or 2.5 Gbps in D3, and the commit message only describes
> clearing IGC_I225_PHPM_DIS_100_D3 when 10 Mbps is unsupported.
This change is exactly for the purpose of replacing the static NVM 
policy, in cases where it is not applicable. The NVM by default disables 
all speeds but 10. We want to check dynamically and enable 100 if 
needed. There is no NVM variant that enables 1G/2.5G in D3.

> 
> This helper also writes IGC_I225_PHPM without checking igc_check_reset_block()
> or igc_enable_mng_pass_thru(), unlike igc_power_down_phy_copper_base() and
> igc_setup_link(), so it can alter PHY D3 settings even when manageability
> firmware owns the PHY.
> 
That is fine. Writing the PHPM in itself does not change the link. It 
only affects subsequent auto-negotiation in D3. Therefore the check for 
reset_block is not required in this flow. It should be checked before 
any PHY /link reset, which is indeed happening, and this code isn't 
touched here.

> [Severity: Medium]
> Can calling igc_phy_supports_10mbps() here stall rtnl_lock() for seconds on an
> offline PCIe device?
> 
> When the device is surprise-removed (for example, unplugging a Thunderbolt
> dock), rd32(IGC_SWSM) returns ~0U and igc_phy_supports_10mbps() reaches
> igc_get_hw_semaphore_i225() via igc_read_phy_reg_gpy() ->
> igc_acquire_phy_base() -> igc_acquire_swfw_sync_i225().
> 
> igc_get_hw_semaphore_i225() loops hw->nvm.word_size + 1 times calling
> usleep_range(500, 600) twice via clear_semaphore_once, stalling global
> rtnl_lock() for up to ~36 seconds and blocking all network control-plane
> operations.
> 
> Even on a present device, this performs up to four PHY semaphore and MDIC
> reads under rtnl_lock() when wake is disabled and supports_10m is discarded.
> Guarding the query with pci_device_is_present(pdev) and skipping it when
> !(wufc || adapter->en_mng_pt) avoids both.
> 
Notice that this change in v2 (put it under rtnl_lock) was made solely 
because an earlier review by Sashiko suggested it. Strange that it did 
not catch the same potential issue that it is now raising.

Potentially, any HW access under rtnl_lock can lead to the same stall if 
it races with a surprise removal, and we have many of those. I am not 
going to try to fix all of the possible bugs and corner cases as part of 
this, focused, patch, and I do not see the point of wrapping just this 
one part in pci_device_is_present.

Between the risk of stalling rtnl_lock for long seconds (global effect) 
and the risk of failing to apply the correct setting (essentially 
keeping the safe 'do not disable 100M' approach), I think the latter is 
better.

So I prefer to drop v2 and go with the v1.
