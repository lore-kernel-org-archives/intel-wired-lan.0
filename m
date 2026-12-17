Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB549606A689
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 17:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jQTZ0Th9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KJfKl9rJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C54A141103;
	Thu, 17 Dec 2026 17:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 07XoyusVBXH2; Thu, 17 Dec 2026 17:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB5E841105
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797528581;
	b=U7hLmccsnhKlmM41r1EpsmDepIL/01Exw8c/3zYwShriiFVfiIhtz3w8petoZGE6CI9/
	 iooxDHA0fWYyqFYbFd1BqNN/f3dX9E0a8zACnXf3J30SW0zSun6gq7vidGIs1i8LOD7qf
	 MY/k8ZkC2heeiYuLFN+Dg/4k1ZWXDJqXje2c+ZlGDC/j54LpMsZAwpSA64HgG4kqxlDM4
	 +RmpIq0OqdUPkTp6dwK15OHhqh4uOtUOI262Xt9wLcOBIio2UpVFK6i5ZZEb0Q/tLXf/K
	 Kip8B/DpWnAbO7ARzVtFStfgV01I9Cks2YPUbyXVqK2JgjCXcDguH033UI0dlWh47EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797528581;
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
	bh=DihFtsSKa8KijqtUiVkfX4nOEo9Mzrq13EYodlolE4c=;
	b=M98wR1n0zBxpdJXO5KFIw64ZzIYYAPo/fLYpriCDbv5ieRtfl8QA2NyFW1pu11kA6Udo
	 wcINFSrGz7EhW/KPS75zvZ2+iBo5/egKgK1EIEJTepAi/tk8Gx7jRvbqGgtGGwYF+M4bd
	 cj2ah8X1uqA6Ia+PA338/+osI56qoSkP0Ayyt/AowukKhYePleUUMoWhDIv6326oGqUTN
	 HksAZZ2cJ+stnCpuZUtbdfJfrr+a31GWhdb2tY/nPesm3moQpoMw4GJLnLSTA3KBaXweT
	 VvStDxJfbawF126ZsYj096Z/HWQEEBVMX9bwqjjQCizmLKPAm9MHH1z3auzYlsAczCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KJfKl9rJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797528581;
	bh=DihFtsSKa8KijqtUiVkfX4nOEo9Mzrq13EYodlolE4c=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jQTZ0Th9F3Zd0KhPBALZPv5vKGDodDZ4AYcEji6Anymw0lc6ez8Z19mvTaz9Jbrog
	 TKlbxXhTSWnvZRVghVTzZnD06HirNtpyFztRJYyV68d/trbFw0RXZK8gVzzcNBmgka
	 zsHxdgLQqsYBA5U4kmkMaikEOH8WRiWIwVrxPCnoysuAzjmUqFcBsG+Hgc7j/iXPvS
	 +mGznDcv+BU0UOa7XS2iGnsQOOVel22+dMXnKY/Ef0Dthu+p+Ep4C0vWUvMO2A+5E7
	 23PCODfDQGBvfc/ShejUdxJ56BqQG0tZFizls6NzFEYRHd1zBfyxWlZI2aWd/5Fu4g
	 KR1OE11nzYFNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB5E841105;
	Thu, 17 Dec 2026 17:29:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F258DE5C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D778341105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ik0qM91UAB8o for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 17:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 984E441103
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=KJfKl9rJ
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 984E441103
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797528579; x=1829064579;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=DihFtsSKa8KijqtUiVkfX4nOEo9Mzrq13EYodlolE4c=;
 b=KJfKl9rJVRA60YM5Pf5XJtR3BR0M065opPK7WmkaygUFC3tGbPcwewyv
 xFkIpbLMvDt7EAIToGXLQdy9AT4Gv15x8vipPpzcDby2uQ2v9yDWlphfe
 MDyHSZowhkHL3UVdmr8XX8NSzUsbopQZKv0RjEo19zcrouuPS7tUGUNV1
 rFIm4kfKyMXR7NgAqwwja1FIAqiE4JjBLD74TJeYl1691F8jf78LJx9hZ
 pQ+ScmKkfKVith0DfOJYGaU53M97OdLgr1GMd51Re/RIgNX6U+xxnnp/E
 CNmtTsU02aLwMuaRXs4oNrmGC7RwCNX8fuwWSbcygflcJ4bHrOld4SrYH g==;
X-CSE-ConnectionGUID: hZERmUi8SFGcku0kNk5CaQ==
X-CSE-MsgGUID: 6Bng3mF2SZWLHcBgBNVhPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6667720"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6667720"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:29:35 -0800
X-CSE-ConnectionGUID: Omip2Qn4T168xJznFH4yDA==
X-CSE-MsgGUID: zdu8ySj2QmWSNOSpYUjtsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17808100"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:29:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:29:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 09:29:34 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.42)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:29:34 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by LV2PR11MB9598.namprd11.prod.outlook.com (2603:10b6:408:379::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 17:29:31 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 17:29:31 +0000
Message-ID: <4a0deb24-2a2c-42e0-978a-3555587eb4d9@intel.com>
Date: Thu, 17 Dec 2026 09:29:29 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v6 2/6] ice: fix removal of PTP timestamp tracker
 during reset
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-2-0ec1a718cb8a@intel.com>
 <sashiko-outbox-274316@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <sashiko-outbox-274316@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0213.namprd03.prod.outlook.com
 (2603:10b6:303:b9::8) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|LV2PR11MB9598:EE_
X-MS-Office365-Filtering-Correlation-Id: 59e71723-c3b9-4373-4b35-08df5c634f0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|5023799004|11063799006|6133799003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|3023799007|18002099003|22082099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: vRgCUNHG/ObcO1CFNUMsB2gKFd0YyKvxlSx2XNImrEVyEEmIRxV2HLwvpxkrFnJPKBAF37WQqq//BarEab4oXkk0RAqinApg5XIEK7R4CMH1i6OYEGP7BHSC2zqg8Vz11EkeFCqC3SEkco/4pbWOhaB/sMx8Fr/WSbq9uk5ywmktqzU9K7Y9ay8VzgYsDTvlte4EvSEOX+ZfnO+jDb+i8xK7ufogzOn8spFdEBxd3DlLEkVrlfAjRPjE+cJJEXFMyy95e9AKcNnLXO+2fa9joVenS3PJ1gs52mgG6Hqu/GUxBUAKsUvFN0rGqQ+5CZxoYiYsS5DtqBu+QpqfHoOsGl7SmoKfrqAKxiKahh9z/MQeloq+U74xrmrFI2MbLvzxeosoyYfB4gVwQ6hZF0Q71Oc/zbqK5Wgdy3wFac2xxOPlch7pftOUoYSKh2Wrs791yw1aINdZdOTeey2XaS7fUBr/yrzmAXpenZfNg6O5/K2b26rF/heUrIjADLUjWTS26HjNc6TTihcaxWxVHMG7HrGSlZsKCPxzVEoSus4y0nC24noRWLM48uMhN+vDiGARNO1w53km/TosGgp5NUEt7Z1hxGDt2psk5StZ85m7UlzSLb90qWAIF1luG9y7b8hJUH0LJzY6iGBT4umBW/MFcwB+SGqsg13aw9KpGJCoj54=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(5023799004)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MjJ2aFMyeFVQRHQ2UE53VmZnTFdvZU5MK2UxSGQ3S2NaMzRObGN2aUM0Sk9y?=
 =?utf-8?B?SkJsM3JWOHBGazc2SVUxSWJJUEVtZ0huRTU5ZjV2azVrVFQyNEhacE9HMEh3?=
 =?utf-8?B?eENlLzVzditzSnd2L1ArakY1YlQzSlBPTFBhTi9vZkxsaVBSRzRvdkdLazVx?=
 =?utf-8?B?ZUVxRHUrd0lCdmpVQ2Qwa0UxRExuWlRpYmN0NEhhVFgvY0t2M2RWRDFWc0Fr?=
 =?utf-8?B?RzQ3bGs0K2RZVlpjc3hBbFh3QzdIYldhT1c4UFNKSENwOWdhclA0UjI4bTZt?=
 =?utf-8?B?K1QwNlprckgyQTNYRkRZUFlzbXlqUjc0bzU3VTdRUFhSK2N4RFNkVUtabHVq?=
 =?utf-8?B?eHQ5RlBYOUVHVnhYOVZ6eGF6bDJ3VUl6Q3NWTDludGtQWmZKOEhzNWtWUTBj?=
 =?utf-8?B?Rm84SGdwcERZVnlVcklaSWFHeFNnNnJKZmxIb2ZNRUdsYzMxUGFxUStJSWt1?=
 =?utf-8?B?cW9IeWI0UEZFTXFlN2lWV05IQzIwV251ZFNXWEJYMklrSmRsM3N0U0tDS294?=
 =?utf-8?B?UXRYbU00SkJFVTg1ZmNyejY0SXhWZ3k3T3dhOFFYSWN2eHBaSUNvMXFqV3ZD?=
 =?utf-8?B?YmVZbFlnYkNCMXMxQkhic3ljZmNReW04QjlseXhvVGF6QU9TOHQxZXN3MGJj?=
 =?utf-8?B?WkRSUjRNUjhncVRGS3IvZWp6NnVtUjRIUjdEK0Q0eTU5NmFNZUVNVW9Iamhz?=
 =?utf-8?B?d3JPU1ZGbXZLVDJWdWNLRUJqNjVPbUdMTG9YWmFTZHVqSkpIOEkySFFUUWcy?=
 =?utf-8?B?bGo4Q3ovN1RRK09pSEtLaGNsMzg5UWZiT0wvUVVaZjIrTnkzSDF2NG14bkRp?=
 =?utf-8?B?QXZZazhHQWptT2ZKbUg5VE5DN3J0eDN4MjB1TzNjWkJmNUVEQmJ3MnJhSEox?=
 =?utf-8?B?NUVyZXRNUW4xTnF4UjFCTzNhQlFMTC9DWXNjK1pHYlVPc3g5b3dXc1ZoRGtR?=
 =?utf-8?B?bUlSV2d6VVVVWDdxOUk1cHcxVVZsTmRTZGpKMk10NlVzdTlxSXVXOEhGWjlS?=
 =?utf-8?B?T1dMdmpldDB5M0Z4Vlp0cTNsWjVkTytHcFY2TXI4cXQwejJzYTNEWi9lZnB6?=
 =?utf-8?B?dittUkdadFIvM0JjU0hGWVRDLzhodDE4Q0ozb2dMYi8zeTRkMTh4c0M5V0JC?=
 =?utf-8?B?NDRPRTMxeFFDbCtiZkF1cWJJRVFyN09qeTlDQlpSY3N2NDZ5R0FJR2JteERO?=
 =?utf-8?B?NGxXUHgrZUM1djBVcWlBQk8wSUxGeC9DV0dhVVBMK25tcXZSeURYaUNhb25Z?=
 =?utf-8?B?Ky9oTVFaeWpBY1pJaENxc0JPYW5ZaXNZOEdUYlg1SWE0U3N6aTFFLzdIYzBv?=
 =?utf-8?B?Tmw3cDYzSlNhckVtR1pkZGFPckJuVjdWQ2ttU0VpRTlFYmI3K29zUVhRQnMy?=
 =?utf-8?B?UlN1WERFRi9JbTg1bXNFRFFqY2o2WlJnSjRYK2JKcnNrTU1tRWFFSkNSUUlx?=
 =?utf-8?B?Ykd3b211b3hxR2txSTRqanZLWWs4dlhqcXQ5R3I4T1NySGJmMjhqNFQ2R08v?=
 =?utf-8?B?V05keFI4RG9MRTFiengrVEFOYWoybnh4RkkyYmdYOVhKK1h3b2dKbFUzWXps?=
 =?utf-8?B?c2pxQXhtQmRjaXZXUFh6VXR2NHp0OWhNeGE4RjJSVXFmeFlmbXhNNndjNUlT?=
 =?utf-8?B?dzJiM2RjUXh5REpwRjIvYVJ4OHVxcDBrbUNPL1h4UWJzTnByeGQ1NlhOTmpy?=
 =?utf-8?B?WUY0ZVpqQzRQVy9sTGpoZzFsdURPblg3Y1dTSlNmak9rbnhRYys4SkRSWUFa?=
 =?utf-8?B?OFN2eTgxM25IME1vai8wV2tLVDBXSXpPcGZqVHkyeGtvY2hXOWN6bUxScHcw?=
 =?utf-8?B?ZUJMdG1DSmZmbldRWUR4ZXdySlM3N2h0blRORTIzTXBpQTNWYUhhQ1RLSmFG?=
 =?utf-8?B?b3l6MUtYNHcvVnVqQUFDN1JqdFpRWVg5M0NFREkzMGU4RVQ0MTdFUk44N2da?=
 =?utf-8?B?UUxYeVo4WkpLQlY1bFIrWjludEZTVWVlM254NGxuWWZZZC9pU1ZQWnc4Y3F3?=
 =?utf-8?B?by9pNEcwc2N3NVBZWEZ6N0tzVVlicUpDRFMyMllmQXpRanhhaUdMS1BONE5r?=
 =?utf-8?B?TGV3WFlYbGlnNllpQnVIOWo0NG9iM0xVWm1nNXJCeklYS3I1R25UN2djUExH?=
 =?utf-8?B?b1IxUnBGY1d4OG9BMWZrV3dPU3ZkaEZhWWRhWVY4RUw0NitqZHNmVUJxTHYy?=
 =?utf-8?B?NStuRDVlNWdsY2tXcFowL1J1R1VObmRoajJURHlQc29rMnpITTJMRDhyMUhv?=
 =?utf-8?B?b1ZWNlIvSGZNbUw5M0xNZkVXME5XY215UEYxRVp4UlA2VTlwZ2pVSGwwNDhR?=
 =?utf-8?B?ZTVLQk92STI3SjZCUDJieGE4YzBJOVNrcFlkQXgxSEo5YU9zSGNEd0tpVlgv?=
 =?utf-8?Q?ox4+4NGe3ILIlAr8=3D?=
X-Exchange-RoutingPolicyChecked: mUWnITu+Iqgd92vTkzzvKJ5bWZiuadAtBoHOfo4ANWrNx/pItV+6FzX631i00+RbCgs3LUcYqGBjbC6We6e1tiZfujI4rlnlLPwE0WSfqKo5hSlv8pWqQQPJoDqqJBfivGNIu0CYVlvUOojCf+u1IJqGhLaNaNWCFGVGbvV7yVsZdUOlp7CV4g88+vIaXq+KSibTm1zGKrl0IKk/WZS7ddsdFaROAPuGrhPuc6M+gamP70WRZ0w7iTCnkPU7ui/EF4Kt0oLejjjmBAOsRlqX20OMYRbefNIBrC65erh/9o3vOAthwlVVqAwr5UM9OQ/oFZaV4TLrzszWOSUN+/47Ug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 59e71723-c3b9-4373-4b35-08df5c634f0f
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:29:30.9480 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TE4D1uqIq1pBL49w12w2RmplDrNpgL2lKy15+eUiwGvSjbBeHzyNv6kQNmTdL2hGuhtIuO2Z7j/RK97Y0bmc9abcz8QbIDEPIBAr80A0WWI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB9598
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 5:30 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] ice: E810 LL_TS reset race strands
>   ATQBAL_FLAGS_INTR_IN_PROGRESS and hangs
> - [Medium] ice: active Tx tracker in ICE_PTP_ERROR causes TSYN_TX IRQ
>   storm and SKB pin
> - [Medium] ice: cross-PF reset race and lockless TOCTOU in
>   ice_ptp_flush_tx_tracker()
> - [Medium] ice: stale E810 cached_tstamp across reset drops or corrupts
>   Tx timestamps
> - [Medium] ice: pending Tx timestamp SKBs pinned indefinitely on failed
>   reset/rebuild
> - [Medium] ice: missing synchronize_irq() in ice_ptp_prepare_for_reset()
> - [Medium] ice: unflushed Tx tracker causes IRQ storm on non-owner
>   E830/E810 reset

Ugh. I forgot about these issues. I'm not sure which is worse: blocking
timestamps on a functioning system after a reset, or all of these faults
that are potential but rare in practice. I guess I'll drop this patch
again in v7 and hold it until I can dig into these issues. :\

> --
> 
> commit 4023dab799cf58a6a4bce7719638b79f8e595b14
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: fix removal of PTP timestamp tracker during reset
> 
> This commit removes the ice_ptp_release_tx_tracker() call from
> ice_ptp_prepare_for_reset() so the Tx timestamp tracker remains allocated
> across CORE, GLOBAL, and EMP resets.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 29f4e91c65f03..73c4a58181415 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> @@ -3121,8 +3121,6 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
>>  	if (ice_pf_src_tmr_owned(pf) && hw->mac_type == ICE_MAC_GENERIC_3K_E825)
>>  		ice_ptp_prepare_rebuild_sec(pf, false, reset_type);
>>  
>> -	ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
>> -
>>  	/* Disable periodic outputs */
>>  	ice_ptp_disable_all_perout(pf);
>>  
> 
> [Severity: High]
> On E810 devices using low-latency Tx timestamp interrupts (ts_ll_int_read),
> can leaving tx->init set and tx->in_use populated across reset strand
> ATQBAL_FLAGS_INTR_IN_PROGRESS and permanently deadlock pf->serv_task during
> rebuild?
> 
> kworker (serv_task)               <hardirq> (ll_ts_irq)
> ice_prepare_for_reset()
>   ice_ptp_prepare_for_reset()
>                                   ice_ll_ts_intr()
>                                     if (tx->init)
>                                       ice_ptp_req_tx_single_tstamp()
>                                         atqbal_flags |= INTR_IN_PROGRESS
>   ice_reset()                     (FW reset drops completion IRQ)
> ice_rebuild()
>   ice_ptp_rebuild_owner()
>     ice_ptp_flush_all_tx_tracker()
>       ice_read_phy_tstamp_ll_e810()
>         wait_event_interruptible_locked_irq(...)  <-- hangs forever
> 
> Neither ice_prepare_for_reset() nor ice_ptp_disable_timestamp_mode() disables
> PFINT_SB_CTL or synchronizes pf->ll_ts_irq.virq, and ice_ll_ts_intr() checks
> only tx->init before chaining another REG_LL_PROXY_H read. Because
> ATQBAL_FLAGS_INTR_IN_PROGRESS is never cleared on reset, the unbounded wait
> in ice_read_phy_tstamp_ll_e810() (or ice_ptp_prep_phy_incval_ll_e810() while
> holding ice_hw_to_ptp_lock()) permanently wedges serv_task and blocks
> recovery and module unload.
> 
> Disabling PFINT_SB_CTL, synchronizing pf->ll_ts_irq.virq, and clearing
> ATQBAL_FLAGS_INTR_IN_PROGRESS during reset preparation would avoid stranding
> the flag.
> 
> [Severity: Medium]
> Can leaving tx->init set and tx->in_use unflushed cause an infinite
> PFINT_OICR_TSYN_TX_M interrupt storm and pin SKBs when
> ice_ptp_rebuild_owner() fails?
> 
> If ice_ptp_rebuild_owner() returns an error, ice_ptp_rebuild() transitions to
> ICE_PTP_ERROR and returns void, and ice_rebuild() still re-attaches the
> netdev and calls ice_ptp_restore_timestamp_mode(). Because
> ice_ptp_is_tx_tracker_up() checks only tx->init && !tx->disabled,
> ice_tstamp() -> ice_ptp_request_ts() keeps accepting SKBTX_HW_TSTAMP packets
> into tx->in_use even in ICE_PTP_ERROR.
> 
> When the interrupt fires, ice_misc_intr_thread_fn() calls
> ice_ptp_process_ts(), which returns early when ptp->state != ICE_PTP_READY
> without draining or timing out tx->in_use. ice_ptp_tx_tstamps_pending() then
> sees tx->in_use non-empty and re-triggers PFINT_OICR_TSYN_TX_M in an infinite
> loop, saturating a CPU and pinning up to tx->len SKBs until driver unload.
> 
> On E810 LL_TS devices, ice_ptp_ts_irq() and ice_ll_ts_intr() also check only
> tx->init and continue issuing REG_LL_PROXY_H firmware proxy reads against the
> failed PHC.
> 
> [Severity: Medium]
> Without a per-PF flush in ice_ptp_prepare_for_reset(), can
> ice_ptp_flush_all_tx_tracker() on the clock-owner PF race with a secondary PF
> that has already finished ice_rebuild()?
> 
> CPU0 (owner PF serv_task)         CPU1 (secondary PF serv_task)
> ice_rebuild()                     ice_rebuild()
>   ice_ptp_rebuild()                 ice_ptp_rebuild()
>     ice_ptp_rebuild_owner()           ptp->state = ICE_PTP_READY
>       ice_ptp_init_phc()            netif_device_attach()
>       ...                           ice_ptp_restore_timestamp_mode()
>                                     ice_ptp_request_ts()  (new SKB)
>       ice_ptp_flush_all_tx_tracker()
>         ice_ptp_flush_tx_tracker()
>           ice_clear_phy_tstamp()    <-- races outside tx->lock
>           tx->tstamps[idx].skb = NULL  <-- drops post-reset SKB
> 
> Each PF runs ice_reset_subtask() independently, and secondary PFs bypass
> ice_ptp_rebuild_owner() and resume Tx timestamping before the owner finishes
> PHC initialization. ice_ptp_flush_tx_tracker() clears PHY registers outside
> tx->lock and increments pf->ptp.tx_hwtstamp_flushed unlocked, so it can wipe
> valid post-reset timestamps and SKBs on secondary PFs, race with concurrent
> PHY accesses, and miscount tx_hwtstamp_flushed.
> 
> Flushing each PF's own tracker in ice_ptp_prepare_for_reset() after
> ice_pf_dis_all_vsi() stops Tx queues would avoid relying on an unsynchronized
> cross-PF flush during rebuild.
> 
> [Severity: Medium]
> Since tx->tstamps is now preserved across reset, does
> ice_ptp_flush_tx_tracker() leave stale cached_tstamp values on E810 after
> clearing the PHY timestamp registers to zero?
> 
> E810 has no ready bitmap (tx->has_ready_bitmap == 0) and compares newly read
> registers against tx->tstamps[idx].cached_tstamp. During rebuild,
> ice_ptp_flush_tx_tracker() calls ice_clear_phy_tstamp_e810(), which writes 0
> to the PHY timestamp bank registers, without resetting cached_tstamp to 0.
> 
> When a post-reset Tx packet using that slot is polled before hardware
> captures the new timestamp, the zeroed register mismatches the stale
> cached_tstamp. In ts_ll_read mode (where ice_read_phy_tstamp_ll_e810() ORs
> TS_VALID) and ts_ll_int_read mode (where ice_ptp_complete_tx_single_tstamp()
> has no valid-bit check), this delivers a bogus extended timestamp to
> userspace; in SBQ mode, ice_ptp_process_tx_tstamp() drops the valid timestamp
> prematurely.
> 
> [Severity: Medium]
> If a CORE, GLOBAL, or EMP reset fails before ice_ptp_flush_all_tx_tracker()
> runs, do pending Tx timestamp SKBs remain pinned indefinitely?
> 
> With ice_ptp_release_tx_tracker() removed from ice_ptp_prepare_for_reset(),
> ice_ptp_flush_all_tx_tracker() in ice_ptp_rebuild_owner() is the only
> reset-time flush. If ice_reset() fails, ice_rebuild() aborts early, or
> ice_ptp_rebuild_owner() fails in ice_ptp_init_phc(), the flush is skipped
> while ptp->state stays ICE_PTP_RESETTING or ICE_PTP_ERROR.
> 
> Because ice_ptp_process_ts() returns immediately when ptp->state !=
> ICE_PTP_READY, the 2-second timeout cleanup never runs, leaving up to tx->len
> SKBs and their sk_wmem_alloc references pinned on the owner PF and E822/E825
> secondary PFs until driver unload.
> 
> [Severity: Medium]
> Removing ice_ptp_release_tx_tracker() also drops
> synchronize_irq(pf->oicr_irq.virq) after ptp->state = ICE_PTP_RESETTING and
> ice_ptp_disable_timestamp_mode(); can an in-flight OICR interrupt now race
> with reset teardown?
> 
> CPU0 (serv_task)                  CPU1 (<hardirq> / irq thread)
> ice_prepare_for_reset()
>   synchronize_irq(oicr_irq)
>   ice_pf_dis_all_vsi()            ice_misc_intr()
>                                     (OICR TSYN_TX still enabled)
>   ice_ptp_prepare_for_reset()
>     ptp->state = ICE_PTP_RESETTING
>     ice_ptp_disable_timestamp_mode()
>     wr32(GLTSYN_ENA, ...)         ice_misc_intr_thread_fn()
>   ice_shutdown_all_ctrlq()          ice_irq_dynamic_ena()
>   ice_reset()                       ice_ptp_tx_tstamps_pending()
>                                       <-- races with ctrlq/reset
> 
> The only remaining synchronize_irq(pf->oicr_irq.virq) in
> ice_prepare_for_reset() runs before sleeping teardown steps while
> PFINT_OICR_TSYN_TX_M is still enabled and ptp->state is still ICE_PTP_READY.
> An OICR interrupt arriving in that window can run concurrently with disabling
> GLTSYN_ENA, ice_shutdown_all_ctrlq(), and ice_reset(), re-enabling OICR
> interrupts or accessing PFINT_OICR and PHY registers during reset.
> 
> [Severity: Medium]
> On multi-port E830 and non-LL_TS E810 devices, can an unflushed tx->in_use
> bitmap trigger a tight interrupt storm on a non-owner PF that rebuilds before
> the clock-owner PF?
> 
> A non-owner PF skips ice_ptp_rebuild_owner(), sets ptp->state =
> ICE_PTP_READY, restores link_up, and calls ice_ptp_restore_timestamp_mode(),
> which software-triggers PFINT_OICR_TSYN_TX_M while pre-reset bits remain set
> in tx->in_use.
> 
> On E830, ice_ptp_ts_irq() runs in hardirq context. Because hardware reset
> cleared tstamp_ready, ice_ptp_process_tx_tstamp() skips the stale slot until
> the 2-second timeout expires, and ice_ptp_ts_irq() immediately re-triggers
> PFINT_OICR_TSYN_TX_M before ice_misc_intr() re-enables the interrupt with
> ICE_ITR_NONE. This monopolizes the CPU in a back-to-back hardirq loop for up
> to 2 seconds (or until the owner PF flushes all trackers), and non-LL_TS E810
> hits the same tight re-trigger loop in ice_misc_intr_thread_fn().
> 

