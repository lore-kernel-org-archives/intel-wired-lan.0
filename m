Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F980606A32F
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 21:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xqlMFbo3;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XFqZJsUN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 441DF40C2E;
	Fri, 11 Dec 2026 21:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TR7w_GhV2Gm1; Fri, 11 Dec 2026 21:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D32E340C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025130;
	b=KX+esR3w2wzNO9Cj+swsQN8Dtgkvon7WsHFgk9bQV0Ir2RVAfwp8PR2cn1tjUEZXayFf
	 CVyH58Ax4c8s1q8EQFwwfuIWZyWvo8ovA6eN9m2R407hcOqYuIiLkdjwnpPNJD6HVtX8/
	 pbAIL6waEjPy0R89Yfvpnz3csnDsdYdGDaU/J+2XyaVaN1ndunJ8MOU5LBGaAEqbLvix6
	 SoDRhQ8MER7H8sLfxvO0Q/4+DYMYIGIYcpx1kEw/t2kiC3kCeikpif50Aa6LvWb3I6seC
	 SKfHGFhMxgX3Ev8JsaXWVfNvZdYGOMDTrgswIKHCA40Hcp3STWLvmprSfZvxkLufgGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=fpm2sKQbyBFb/AvwQx0Bj63lqVM7GrYxo+WesJe9xf0=;
	b=jhzeS7r6oXMt5ktl9vyxAQn/0MB2e+YuiThCdW7Yhow+VdGIqUb0H1p+FfgBfDCuyAqf
	 esmFPRzsprYlXN/gPMf/PfavQWl/9eSOhx/NLZarj7Yo+93Pvkb3AA1iu1rMxx0hOEdH8
	 pCGcsyQSUZGE9Syruvn5SI1deM2PZyDTniKPmqThfIDUmkPn5/6hV4gTm2rKVE7holGi8
	 CsnETVjeq962sGjfJonAdg7D+yzyM+dRcBVx9MRakpl/hUMDTe0ZyEN4AmUeoE4KiImmf
	 76Ni12/CH5SOIV4CLP0gSb07zuCxAcBUtOOCqhNaSEy9BpUO7q3t0AzNAH8dOyNv3YA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797025130;
	bh=fpm2sKQbyBFb/AvwQx0Bj63lqVM7GrYxo+WesJe9xf0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xqlMFbo3J4WQpNs5sUIHCl37hIHBpxH8lT+2LBi9STwd9V1PKzSDKlJKdB6P9agWA
	 z1/t5Pe6rXro4hhqvuLIVqDbK+flWDQzd7pliebMBxbhnv5tY4nh05PhnquRZrz8SS
	 7G57TxkYJFrVvdpnaNdUhxxgt0mJysBcobjbqZYSDs1isjSWwJASMgJOXHxWG/HeRz
	 q9w5wbGpVpzvJpBVeHjvK5BJyjdmf+lBg7TO2FDtZrfJvyYHL+49MBPZr/aQzt053q
	 vrRwyv2hVYFKhlAhm9m4XZM/In8jtZRLXoNnHrjrF9J7ije7TUTW/RB95Ig1odlRVo
	 IaMO3nz9kLdJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D32E340C24;
	Fri, 11 Dec 2026 21:38:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 021CA372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:38:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DCACC40149
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_f7O5M1Lt6m for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 21:38:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D43E740111
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=XFqZJsUN
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D43E740111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025128; x=1828561128;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=fpm2sKQbyBFb/AvwQx0Bj63lqVM7GrYxo+WesJe9xf0=;
 b=XFqZJsUNQxKhwpJz+H7SJCng8rpbbDjN9I1dw1ql1LVp3nJdP+GM3MyV
 qdtOU09Qmz/xBWxM9Jm9ZsfTvE1ATvGXiYccQJrIIuleFKN6O1SDqf6GU
 7OH1Pbhv5OEFZz0czG3SWrB1L5mYNMlUEZXXFsIDT/OT28Z/goU+wCA3J
 43QoABn7HkFMuCGEvKIkRyB6fvx24GKZ51QkbCgZhfd9i7GLZvnajUzfJ
 GNCAu5m79eNYXihazvCy8Hh3S5iLfCvEnc4pXwvm2CkgRFEF0INyR2m1A
 VRmQTPFgCqVXhxWdK3o6Z2HemOtEnCa6E6wovAIJh+VtY0+6bLRSPSPJP A==;
X-CSE-ConnectionGUID: Orkp9TjQQB2b8l1Bv+Y2AA==
X-CSE-MsgGUID: m7lXbrkmTNqF6CZ7VxZPmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5969960"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5969960"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:38:45 -0800
X-CSE-ConnectionGUID: FBjeWv2iQay/vFlTmcgn9Q==
X-CSE-MsgGUID: gOs9uGQnRh6BCSY6pra94g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16097184"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:38:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:38:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:38:44 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:38:42 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by DS4PPF240F42FB7.namprd11.prod.outlook.com (2603:10b6:f:fc02::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 21:38:36 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:38:36 +0000
Message-ID: <a38d08d0-ae55-425a-bf24-c3c4dbac7bb6@intel.com>
Date: Fri, 11 Dec 2026 13:38:32 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 2/4] ice: do not leave switchdev mode while
 subfunction ports exist
To: <netdev-bot+sashiko@kernel.org>, <poros@redhat.com>
CC: <netdev@vger.kernel.org>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <aleksandr.loktionov@intel.com>, <horms@kernel.org>,
 <michal.swiatkowski@linux.intel.com>, <grzegorz.nitka@intel.com>,
 <pmenzel@molgen.mpg.de>, <wojciech.drewek@intel.com>,
 <marcin.szycik@linux.intel.com>, <martyna.szapar-mudlaw@linux.intel.com>,
 <ivecera@redhat.com>, <alice.michael@intel.com>, <jbrandeb@kernel.org>,
 <patryk.holda@intel.com>, <sx.rinitha@intel.com>, <aaron.ma@canonical.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-3-poros@redhat.com>
 <179628491563.3146.9047666199900210939@kernel.org>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <179628491563.3146.9047666199900210939@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0284.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::19) To LV8PR11MB8462.namprd11.prod.outlook.com
 (2603:10b6:408:1e8::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|DS4PPF240F42FB7:EE_
X-MS-Office365-Filtering-Correlation-Id: 79027f42-cb20-4bcd-b8a0-08df57cf1c72
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|366016|376014|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261021121427099003|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 1kq1+nCOuhrkaykt7kBn3UomeAN1cXI/CFpKggcHjmxxV9cjbWa9EFKkyey9DyMLDywbYsi7CGpUFM5uEv7SRxGUnziYvOG9lrC+4g6M9LvO01DHdRpU0JAK6wNpYE+YVW+2fQ8wFsqAO2uhZOLdQcDVbo6GYxLlkmt3TXk7MbtzdoxY/+2NjruAWyRYd/x5N0F5v4lEQwrWLkhrMdSKE47tPHBRAgmE1Rq+dVhfZgWz3QBbzEnX2foCSojDY4UVog/My8CTw+W0FpHm8AAE2fQ/YFubVwfjheuAWWKyF/2CKERR23R56OGRZvzL8NU70RXz0RwczgL1vNU7Leh0yXEqafXvmgP7j7Cucrng2myZy7/TdYbkl+HQD5qeD6CiDFCCS3OaetmU/ILoBxQLoLGK4YDMyM6owF1rm4qU8B/O8Wpkr75o+v6ENWLRF9Q8aJphLf26KFf/PokwoEVWoSbupM76U6UAeGMk/g1t4SfwNHLodBlKvB4eYlhG3zFnW/wANNG/pAUIwoTiz2U9dWEB+u/lXa2W9bbmXmYMb+BZ0zK5qY1mM6kGpOixuVZJR6uIGIfY6A0kqBw7YlqIVK/91useZFvZisBnCBiIWh65e12NGhuhxkxf4EbijH1toRcdxa+sz5l+Nrsg4RKj1y1mbN7n/tm19bAyiTX6YbY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR11MB8462.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjJIQjVvTDhkQWd1OHE4TnFicjRKZ1k4RlpCTUhPbGloOGZublg4Tm1UMmpL?=
 =?utf-8?B?WmVWU0VFaWtiaUFBd2RpLzJNSVpaMm1ub3RDMUllamRLOTJybnpIQ3gxSXJQ?=
 =?utf-8?B?aEU3RTBrc0NvbytsYTNsTXpqYVhHYlFmUVpDcUtIYTZGTWVoK2ZBUGpPejd5?=
 =?utf-8?B?cGJOSjNKSkd0bWlCd3QvVmplNmVVOG1vY1lkQjdmNlB5MWN4VFpqMWh5OS9Q?=
 =?utf-8?B?ZjBUSmlPMituYld2eVBlNnJxNnRaemU4VE0yWm81UjJYblBRWHprTVpIaHdw?=
 =?utf-8?B?ZWx6cURFbmtpeTdoc1lJNTdja1gvOTdFVy90OURzV3ZnSWdjUFlndWU2LzhJ?=
 =?utf-8?B?VUU2MzhwYzJDdG1icStuZjRyQlg1a2toMnhxQ2s5dGY3RWNDVzVhVklwcDgy?=
 =?utf-8?B?d3NnOUc1Tk1NZEhHZmhIOEg1SUxCZUNPWld0ckRJNXlzdWZKQjl5U0FSa2M2?=
 =?utf-8?B?REVXUFg5eG9RYjdhMlNXZ05qandVYXlGc1oybVBiemUxZTYzRndKWFBhUzJy?=
 =?utf-8?B?VTRnUjAwY2x1TTZENEY0elFNWG81K252anR0a1BGdENSck1zRzdVQXBZNGtr?=
 =?utf-8?B?Zlo1MGR0WjBaRTFGVVFZMVBENm8wZk5ZNkRtNXNmQitmRGU5N1BacUJpckkv?=
 =?utf-8?B?bmsyY1RtVDI2UUdiT2ZXbGdRcm1QWjNhc2ZxdnVKN0gyeXorQ1N6VjJRdGtk?=
 =?utf-8?B?bkRXTjFzMGMrUkticFljUUhqems2V25NQjlJZXpkenliOHJiOVpZUFNmYXhI?=
 =?utf-8?B?VzYwTE12SktNMkNocG5uZWt5MWs0Tk1Rb3VSS09vT2JJQUQxRm9sSVFINndT?=
 =?utf-8?B?MWJ3aTNWT0tldFE4T0R1RTRwcnJNcytiMm1wSlhwVnJQZ0NST1dtTGc5Ukxn?=
 =?utf-8?B?WnYySGRBYmkvdlo0TlBvd2VuUEowbGRCRTB3MldUWU9HS1UvbHhRZU4wdHJ1?=
 =?utf-8?B?SWpNQnhNRkNDNW1TaXk0eWx4bDBJZnI0Z1I0bFI4SEtmdXpSY0VGMjBsNjlI?=
 =?utf-8?B?RVNqQlRwVDVZL0JxRlBlK1cyVHlNU1gwMFY4RTJKMklZUTVYZUxPWDhtRzdC?=
 =?utf-8?B?NlREakJicnVPMURlaFZGM1RjM214dEVNM3RTK1p1Mm5CM2pxLzVxTUZrSkdp?=
 =?utf-8?B?Vng2b2cvV0lLamk3VHU4VHBJaEsyU1dBb2xXbXFlc1lMQ1R0SDNHSkhJWGNw?=
 =?utf-8?B?NmhSQnBTd1JDNXRpNkU3dW9HUkdnd0dCcDM2NW1sbzc0cnNoMVNPMDIzV1Az?=
 =?utf-8?B?aXJMTEkzOWtCMlk1VWpzNllUQ2M1RGdLUTNDK1gwRm5zdmcvb2owTzluL2tU?=
 =?utf-8?B?NEc5MVRhTE8xNHpCWDVnQy9CcmxRZEVRbnlZbUllV25qUFdxSUR2NlhUcFBV?=
 =?utf-8?B?ak0rVWdLNThNbWNuUjVYRFRsb3BpOXppZzZvZFBvWVRlM3hpaE9uQ242cXkx?=
 =?utf-8?B?N2tzRW85dkVoeFdTUmF1YTFqdm1iS2FoRjFkMHZPR3RjUUpIVk9GTmFxMGhZ?=
 =?utf-8?B?anRPaktIOG90RHBFalRwNGlnd1JaTERFZGRnSXIwblZCenNmNDMvY3YydGp3?=
 =?utf-8?B?V2sxcytGVWRMOGRJdGhoV0xtQzk5TlBNNHBJT1dCZUpETzYxWFZYL3NldDFy?=
 =?utf-8?B?OHhBb3lDWnhVUVVPSlVqME42MUNrU2tJZ0FZdWE0Z3k4d0RaWDkxV2FQalZH?=
 =?utf-8?B?OE8vNUNBaFlYbC8yc0p6YTRZdm5jdUx4QmhSakF2ZEgzSW5Bd09HQm9ZOWdv?=
 =?utf-8?B?b1k5UjlyeWpVaWh0YkdFUm5VNUNZM2Y2eXYwOFpMalQ4VHB3U1A2ZUNqQU53?=
 =?utf-8?B?NTJySFJ2YnpnbkZqMDJlNjdRM0JOOUVjdms4YXNoV1lVTWFRZmtLRjUzTkpa?=
 =?utf-8?B?ZERmVWR4ZHZMcEd6bnZjNEt3MHJxZzN0MGd1QWFSVXEydDk3aTBMUm15dStt?=
 =?utf-8?B?UzVzaXMvU3VmMmdEb20xZWNMTWFld2lCd0JmdXJ3OEM5TTQxc2x0Q1NaTjMy?=
 =?utf-8?B?K3RydnZrcUhKN0g3VlVPeVJsVUkrdVowRHJQaGZiWWNlUHlmZFplYzBZTDJK?=
 =?utf-8?B?dmxuWDkxVCt6K0tLajBJWXowYmpQRVNKRW9zbGFMQkJTK29rRTlSQmFvT3Ri?=
 =?utf-8?B?Q2wzZFdkemdUa1pHR0JOSldsUWt2b3JvKzlKTWIzTS9pR2llSk1JWHZvTnBh?=
 =?utf-8?B?WG5oN1dPVGRUREdGVkxFNUdLZ0srVExxY3UzSTdybTlvbi93bllaQjVQY1Vo?=
 =?utf-8?B?M2c3T3BRR2tSQnlFZVhYc3BWb0RLSXdIazViZ1M2ZW1vSzVxRWZqRys3cDRm?=
 =?utf-8?B?cmxHZGp0blgrVHI1aUozMExUR3dCV0xTeFd0ZmllWHB3R0hhUFJobmxGTVVE?=
 =?utf-8?Q?9PgFvNMtbKH0ibms=3D?=
X-Exchange-RoutingPolicyChecked: cMaDTLEOoYpJNeJCjDGS4tj6kiCKlG6WtrhdMZfq+D/Af7uyFQvAxzp9J4AoUVQ3D+BuNxmgHb9QQ1d5taSGqXIHFfqIkDVaq9DMZ/+MbwhJ2U8mYlDn2o4pY4tS58eK4U3xUWgAxKCuq91/I2a3eQ+RgND79i783A2K5/Tgf0z7XIzcWqZUdvSyflwgdwwD9JNEocwKr8dPUXOnyqIjrxRx9HXIDnBj3urlCw+BAIAZQP40JROt8sG0BzB0lBPo79OX+xv7ke4P3/FbbKLNrwdS9TMM7+jcEl11/KTDbWr2Ynaxb5Qh7uhFqM8m7qiB3Dxy4SAR1QetmAVugJQBqA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 79027f42-cb20-4bcd-b8a0-08df57cf1c72
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:38:35.9325 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LQbG/IByEgsanSRdvNiY8wul99kz7LVCa5bKc2n8x5Wbr9ehjcprTM98rWGj6Il5WB0lxMSCdcFu5lgYDFKu2thBPJfGKNyO3snU29cj3v8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF240F42FB7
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 12:01 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] When SF ports still exist, the new refusal in
>   ice_eswitch_mode_set() (drivers/net/ethernet/intel/ice/ice_eswitch.c)…
> 
> --
> 
> ice: do not leave switchdev mode while subfunction ports exist
> 
> This patch makes ice_eswitch_mode_set() refuse a switch to legacy mode
> while subfunction ports exist, by checking pf->dyn_ports. Without the
> check, devlink core can let the change through when DCB is active and no
> rate nodes are exported. The representor xarray is then destroyed under
> a running switchdev session, which later leads to a use after free in
> devlink_nl_port_fill().
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
>> index 6e7bba4738989..44ef1fcfc6e4a 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
>> @@ -356,6 +356,13 @@ ice_eswitch_mode_set(struct devlink *devlink, u16 mode,
>>
>>  	switch (mode) {
>>  	case DEVLINK_ESWITCH_MODE_LEGACY:
>> +		/* subfunction ports have representors too */
>> +		if (!xa_empty(&pf->dyn_ports)) {
>> +			NL_SET_ERR_MSG_MOD(extack,
>> +					   "Remove all subfunction ports before changing eswitch mode");
>> +			return -EOPNOTSUPP;
>                                ^^^^^^^^^^^
> 
> [Severity: Low]
> Should this be -EBUSY rather than -EOPNOTSUPP? The condition is temporary
> and goes away once the SF ports are deleted.
> 
> The same user sequence (eswitch switchdev, port add pcisf, eswitch legacy)
> can also be refused one level up, in devlink_nl_eswitch_set_doit() in
> net/devlink/dev.c. That check runs before the driver callback:
> 
> 	err = devlink_rates_check(devlink, devlink_rate_is_node,
> 				  info->extack);
> 	if (err)
> 		return err;
> 	mode = nla_get_u16(info->attrs[DEVLINK_ATTR_ESWITCH_MODE]);
> 	err = ops->eswitch_mode_set(devlink, mode, info->extack);
> 
> When rate nodes exist, devlink_rates_check() returns -EBUSY with "Rate
> node(s) exists.".
> 
> ice only exports rate nodes when DCB and ADQ are off, because
> ice_repr_set_tx_topology() returns early if ice_is_dcb_active(pf). As a
> result, user space gets -EBUSY from devlink core with DCB off, and
> -EOPNOTSUPP from the driver with DCB on, for the same operation.
> 
> -EOPNOTSUPP usually means the operation is not supported, not that it is
> blocked until other objects are removed. Could tools that branch on the
> errno treat a retryable condition as a missing feature?
> 
> The existing ice_has_vfs() check just above in the same function also
> returns -EOPNOTSUPP for a similar temporary condition. So the patch
> follows local driver style, and that mismatch with devlink core already
> existed.


Strictly, I agree -EBUSY is a better error, but I also do not care
enough and don't think we should force a respin for a crash fix like
that just to make the error slightly more "interpreble". In either case
we get an extended ACK message that spells out what is not supported.

I'm fine leaving this as-is.

> 
>> +		}
>> +
>>  		dev_info(ice_pf_to_dev(pf), "PF %d changed eswitch mode to legacy",
>>  			 pf->hw.pf_id);
>>  		xa_destroy(&pf->eswitch.reprs);
> 

