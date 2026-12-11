Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A72606A330
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 21:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WrI1kQpe;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mhAQMjVj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7385740C64;
	Fri, 11 Dec 2026 21:43:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Awjf8evuvR0i; Fri, 11 Dec 2026 21:42:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC4A340C54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025379;
	b=TqWBo5K5DVFHiR/z3ir4U+l3GFNPUBrlT60RcmCThIWBURYBxwFsYj6uGg+k9P/AJHgn
	 bPbtetNlPPPnOIG0/psBu+rqTY6GMGrN1yta50H2IjjNtMO3aJOITmLmjtJuWMNIHkhAK
	 1xRos9quFnRgMe5K99W9LtjlIzU8Ax8mQT6dqEAgzxXH4rRqK9jaIZILl5ZyicBjQF4JW
	 +TElj/ZHZ8gRwmeNr3/opCC7EdaVcZm1AiGG27omauB/Ql+RjXEyKQid90KRnBof2lTyb
	 ycp6+fteJSbver/HIk8OcpPjaWQ2nnr9621NWcB5hElURavXVTcQ8qtt39zbskdTliQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025379;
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
	bh=b9gpC23w4V/2GV+OYzQLTmSk91ssZiO+GAbGPejhZzk=;
	b=m5Sx5AiTiXQC0O5bPtTDntQogLnGO1OwxmhZrrKfz7M3UDjGmKEzvOU6pRuLWH/d2IHH
	 NnNFukiHOPtVVlN+nt2DpbYdeVh8gbiPqFuNePz0LA0NlZqtSNSvW2jYGOlOKBTHCMqvX
	 l80Nf6Cbwp4a9PAmRwnu4nWVj0BMFkRmeBLmnr+udBll3mEXRkdXh9X43mNtPi55GJoAv
	 ItMNGuOZ+QxAamGXxxazxxRa84JwQeqjvlwD2x0TCYM7hkNP5cl6rqr5eMe/QHiZ+d0FX
	 7k5iK6tzr7m5LlZ80WcLsTM+sjQZyVr3g/0kH5SW7cExwOZjWLjNdUD4dqHHYpBtlYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797025379;
	bh=b9gpC23w4V/2GV+OYzQLTmSk91ssZiO+GAbGPejhZzk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WrI1kQpeRI/czn6Jak3qLE3EJw3QaQfdd0LlxFbfQkvoWDlKFiNT6rAUYFMEwcaDq
	 DzVupaMoGu7nUN1edQbUeImFyAORQsGV1A58nv5KVaGdQMqnqyQ/7HYgshXUeIC5FK
	 EnL4mWGktEUYzYZIoH0Su8f7h5dDOdjJo2czJPXjguLFVOn2FsFiptY//TjpYiiG1k
	 ommK8YABneCzKWPPZASN+hGGKLBpNzs8zJK49JsI9ZjUW68eby0ymDOolfKp/MHpF2
	 u+eg7yqRB6QD8t9eNQz3yVGP3bc1JJlfKql5w4plMnTtdTtiZOMuRhZrB3Y0l4JPfN
	 M8fvGis9ZonjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC4A340C54;
	Fri, 11 Dec 2026 21:42:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07190762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:42:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E0E8E406C2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m_BOJOcPcSi6 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 21:42:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2A0E2405EE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.15
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=mhAQMjVj
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2A0E2405EE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025377; x=1828561377;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=b9gpC23w4V/2GV+OYzQLTmSk91ssZiO+GAbGPejhZzk=;
 b=mhAQMjVjx+r998NAarJZ96EsxIDV4f5OEaymc70ohNNaRlKtolqQT1zB
 FYvoJcXajBmx7Drq1rnIYRU3lBU2B4M9AtGBqO4VPPCY8D6lH1hbZa0LN
 S8X39FuKFcqeJl/swys6BZCKdvCRumY7fmIF7kLiqiyia14faAU8VjYMa
 KF7cMjokvE/8W/LxfuhzqQ2ndL1VFFpWLq+T09I6w2iAksvd1ZRXPjIL2
 C5EVF8R4Iv8R1xb8hdctl2dUd0K4SgOfyxMKPA5+eH7ZqhUBRpCf30mSb
 NAtULIeLeV1H3MjBBoLkIFVCVxCIAGP+nxrl8rVfL7r5nueXEpCSYme4c Q==;
X-CSE-ConnectionGUID: HOtfyzNAQeCVyHAJGjrqpg==
X-CSE-MsgGUID: 9GcLSqcJSnCyu8hsENKcuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6072953"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6072953"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:42:56 -0800
X-CSE-ConnectionGUID: lv7b2njcSzCNvjlCOPWjNA==
X-CSE-MsgGUID: 68x84RvlSgyd1jGQcTe/cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7482995"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:42:56 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:42:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:42:55 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:42:55 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by CY5PR11MB6536.namprd11.prod.outlook.com (2603:10b6:930:40::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 21:42:48 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:42:45 +0000
Message-ID: <79e9c2c3-5f2f-4623-8ac8-e70a1f89769c@intel.com>
Date: Fri, 11 Dec 2026 13:42:41 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 3/4] ice: resync uplink filters after a switchdev
 session
To: Petr Oros <poros@redhat.com>, <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <intel-wired-lan@lists.osuosl.org>,
 <linux-kernel@vger.kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>, Michal Swiatkowski
 <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Wojciech
 Drewek" <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jesse Brandeburg
 <jbrandeb@kernel.org>, Patryk Holda <patryk.holda@intel.com>, Rinitha S
 <sx.rinitha@intel.com>, Aaron Ma <aaron.ma@canonical.com>
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-4-poros@redhat.com>
 <179628491749.3146.14362879400914207891@kernel.org>
 <20261203095109.3289229-1-poros@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261203095109.3289229-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0372.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::17) To LV8PR11MB8462.namprd11.prod.outlook.com
 (2603:10b6:408:1e8::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|CY5PR11MB6536:EE_
X-MS-Office365-Filtering-Correlation-Id: 454fc27b-720f-4e33-c951-08df57cfb0ed
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|366016|23010399003|5023799004|4143699003|56012099006|18002099003|11063799006|6133799003|22082099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|10067099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: VF6e8BOB2Bawyin7uflMVJgqxVFMgdrAN/Skl64xc6bTwFefJerlkWdbb/A3toaW70xVrpGQoD1XIBTZGGEjPwbu6hpSTm/fl6LwTf18FAlU3FMhVBJ282gvueC/zDvqtIWjuutPD9z7p2ezwx0gYvWb0I+abNS5D0FEG/GILV5EWNRk82tipGY3omAw0agut4Xg4tZcV8eghymlaexowVXn5Ni5/gAlJr6jDwsw6/+/yVqDkWgbqYgLk3og7Cat7cuCm1w/rA79SQOMDCLVQR+hzZXVEi2Qf+8ROBsBQWmbwShmEPOjUtuEc4/4DzGwlObmW9xIcUiTl2BAZBbUN6FR4ekCSrVlWQ1YhNzb19EaFFzSuRRsGegVVOA+EeIynFQTFeyQwsddkOgTJOiwQBiWnNUyx6F1RDaaPxAvSmW6XQBUFB+maTdNEUd6wa7gqDr8pIzG430ymih240toTsMsh7aTMNRGyqkJ2csQKzTAJIAy+fghf4k0fZHZfbqAsZkQxDPPpnIanlVfuBZXWa4XULiUErhlRwS7Mdd9IcV91Ydry8zwf+vyVL1aLXTe6m8FDhQ/eT2JC96+M4VPrQTMeiv7AgSql5NSCPlZ5XwaXCsOHlcSj4eTD0FhmvSOtbH/f2pPrBKs/dChes1+8a5fqdCnKqclSAEVXUOYxvQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR11MB8462.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(5023799004)(4143699003)(56012099006)(18002099003)(11063799006)(6133799003)(22082099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(10067099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V1lsdHJYaGtzc2JYa1UrQkJrcnFzVkJYMngzdGhEa3k2aWZ4Wlo2NFJYZVM2?=
 =?utf-8?B?UURHTHMxZzE4eU1pa1dGa094ZnBBcWdtM0xZWCs1WE42bjhucVVNamZFNTJV?=
 =?utf-8?B?WVJUV1JSNmdaSGRGVUl6ZDB5UEFscTArZVBaWEpSZ3lWMjlsN3kwdEFMVkdw?=
 =?utf-8?B?dktIVzFJYmF1dEJlT2NjOVdYZEp1aEl1bnZZQWtCY0FzRDh2cVlPdGU1SzJD?=
 =?utf-8?B?eWZYenQ5ZmhabTRMbElPVTVWNjI3d3pNSjJoTStTNUU2enlTejFRemJIZmsr?=
 =?utf-8?B?Y3ZnUmtZYlBQT2VyYVBqN0ZSWk01TnQ0S1Y5bVBXNzUyVzZqbCtwcTUzNVNx?=
 =?utf-8?B?V1A3cFM4dlBHek9QSEs4emVFVDBOd3lLc2pPazZzUGFzdE52Z2ZlUGxtSStT?=
 =?utf-8?B?Y1ZEZzVaVXM1emxpWEdQWmQ1RnF4L1h3MnhxRlh6VEo2UXhiMm5ZUEF0b1JD?=
 =?utf-8?B?OVZGMmVEZVE2VWkrL3VnMlBWa2o1eHliNFJNYi9sUFAzV3AzeWpPa2tmSWlE?=
 =?utf-8?B?UTBLVWNDbFFObVErUHFETDNwdWN3ZkN5S3FNV3BnVDdPb0VCM1NjMkxUTTJT?=
 =?utf-8?B?K1k2YkhyVTBXQTFwTE5PeENYTVlXTXNiQW1MSGhVQjVzaktsQlVkM29ZY3dl?=
 =?utf-8?B?cExjWEkxUllvYVl0Qm8vK2pXQXZyQzMybnJCTTNFWThWUm1rVXVXenVTdzEx?=
 =?utf-8?B?bWdEMU9Xd2tMOFdXQTJPSi9wMVFIcWlwcE0xeEgrc3gvMmVJaTJnT0VqU1h4?=
 =?utf-8?B?SmlBTTEzZDRqYjJzc0dQQlE0Ly9VcEZRcUNqaGlmTi9sdmNzTHpmczVNWmVK?=
 =?utf-8?B?ekc0MHdTOHhuYlRscTRTOEE3SUxtbm5weFBZNm8xUlMvQnNBWFNpU2pBekRu?=
 =?utf-8?B?NXZ1L2pZK2hodHFqeWtzbXNWKzV1N3Bza2tTVG9ZRGwzVUZ4UVhlcTkzZlJN?=
 =?utf-8?B?a0lvMFlvMG1Gd2RXdHE2UHJ0M2F2QVVldnM3d05ObWNINjZQY2srWGNIMFMr?=
 =?utf-8?B?NytoZ1NuRUN5d3lkcGRqUVFYbk1kZWIzWjFiRUpEdUo0WUZOYnQxOXpsanBn?=
 =?utf-8?B?azAyTDVoeU5KSk9XNkRSeDJuSVd2K2c3cWlwYzBuRmZMM2Y3MXNaQk9JSXo4?=
 =?utf-8?B?dTZBUmNsOFpKcStnOTNKNzZPOS9xMVZXRitsUGVOZ1kyeEZ5WWR5djZKWGUz?=
 =?utf-8?B?bEFXY2tSbS9seGw1VnY2YVMrWk5UdC9OU2QvLzNiblRUbytkNUF0eW9qYVlF?=
 =?utf-8?B?ZmtCcFQ4SlRuc1ZFdEo2dW1RdlIreXRzSFhIWFQ0TUZzSkpTVEpsNHRGOEpz?=
 =?utf-8?B?Y0hGazVzUmdnV2wxLytJUGt4OGNxQVJmQTkxb0RyWTUzOUcrdjVDRGxpWCtu?=
 =?utf-8?B?dTNoTlNsYlJEM1lMdGNwRGFQdjRQbTNwb1hsRkovdmdWY1dmUkltL0VmQThE?=
 =?utf-8?B?VytVUTVWcFhGVTQyQkpHTDVVeFFFR1lPUUh2VUVVdjNNam5tbkxyd1gyRTJ4?=
 =?utf-8?B?czYrejhmN1RXbWhHV3dWWWRiRjVObUszUjV4TlBWc2M1S3JDL0JjclpJVWFt?=
 =?utf-8?B?c1JkdXluc2xrS0t2SDNNWWdvaWNkRldoRGRQa1VjSkczZS9FVEk2OG9zaGxT?=
 =?utf-8?B?L0l5MFVJdTZqUFF4RFNaRFhWZGhaVXlsYW4zYUEwZWV3cWluR25zaGtSZHpr?=
 =?utf-8?B?QWZtUFVsL3pPSUk1Zit0Q3ZESTBsaXdLZVA4WDBqQ0d3aWdpem92YVdEaGFi?=
 =?utf-8?B?V0pQMGNwZWFLVHNXMkVWMDc3aG1lemtCMzJSNFJ6WlB5S1JLWDIvU2I2eEM0?=
 =?utf-8?B?S0pPVWhaTEhPVmwzWE0vQXhZVWluaDlqWWRwWnM5cUkwWDFQeHFlUU1hVC9J?=
 =?utf-8?B?TXhSUmJER3pIM1pzSjZQb3JTM0NNbHBvSlcvMWZqWWZPeDB6OUxlb1BpNjF4?=
 =?utf-8?B?Yk9PUDIrQ0s5UyswNDZVK2hLY2hvVHRIVUg3eWVpTDEyU0RScjE4MUFTbGk3?=
 =?utf-8?B?Wk5nTjZCYWpGSzc2MEtJQTQrclVzWEtYOU1tNnBEVlBPTDhKRzJwVDVVVGhC?=
 =?utf-8?B?dEhMb0ZHV1pUZEpOdWJZYnJUb0JUMjFrNVE3WVkzYU1VQm9VRm9KMVlUZEZ1?=
 =?utf-8?B?YXg0ZCtmc055NW9qUkx5ZFdQcy9aaG5FaEdZYk01ZEQwSWhiMUd6QXhCRVY4?=
 =?utf-8?B?WUVqcGRPVmN2NnlVdEZhV3lkR0tsbUVuQU1zelVsYllDZmhsSHdrWWM0VHFM?=
 =?utf-8?B?K2lSUCtVRHgvbnpFZ1NxWDY5ODE0Y1pZS2JaNWlGWmZmNzhia0FtVUtFSlNM?=
 =?utf-8?B?ZS9ZY2hCNWxBbTE4WmYrRFo2MDN3RkM1K0tHWFcvUDhEWWFBTEIwQ1lISThq?=
 =?utf-8?Q?hhjnfYyjRzH8uOug=3D?=
X-Exchange-RoutingPolicyChecked: VWgm0ppWmFdRnOMF8OZxuFIunRQ9WqlnkDovMgA1ok1UqHIsiKEiQdXYixLR7JiIb7FBfXtEqE1BLnTr107hokXmcxyGqIahdPmqZp1jNF/im+RXYwC3LZYevjfVd/ZAgCAhJiiOf0O03A2HPTItE+UPG3zZBKEf0Z4h5CpvMOk4BIKpcRn8QyuG8Cg+OLA7/Smfv/anhbMNAhwO6IE4gi319lgRtMflmIL1nnb8MWOGWS/8idm2thmQJ3i5C755d3ufVENYUGKwrvj8es8CJ51U7S40fCy7P8fhhY/aOvDgoWv1BUOPXQ3xOjGxrkPluwEXbik/z96m/oOYEGh2Eg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 454fc27b-720f-4e33-c951-08df57cfb0ed
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:42:44.9641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uFOzIJ3FqK6+/bfpjFvXWEQqalX+G4r954T4Hf5qKRofZvDuoI+sNK+LgCZ8ACaAH/RijBAEYkygmQhY3LzX6MT+KQ1a33pq+CNFUKU0CJk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6536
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 1:51 AM, Petr Oros wrote:
> On Wed, Dec 03, 2026 at 08:01:57AM +0000, Sashiko wrote:
>> Would a per-VSI mutex around the filter and promisc state give the same
>> exclusion, with proper acquire/release semantics?
> 
> No, it would give none. The state the two new sections touch is the state
> ice_vsi_sync_fltr(), ice_vlan_rx_add_vid() and ice_vlan_rx_kill_vid()
> already touch under ICE_CFG_BUSY in vsi->state. A fresh mutex taken only
> by the eswitch paths would not exclude any of them and the handoff would
> stop working, so all of them would have to be converted at once.
> 
> ICE_CFG_BUSY also cannot just become a mutex. ice_reset_subtask(),
> ice_watchdog_subtask() and ice_update_vsi_stats() only test_bit() it to
> decide whether to skip a pass, so it would first have to be split into a
> lock and a separate "reconfiguration in flight" flag, across vsi->state
> and pf->state both.
> 
> That is a driver wide cleanup, and this is a fix for net with four Fixes
> tags reaching back to 1a1c40df2e80 ("ice: set and release switchdev
> environment") from 2021, headed for stable. The review found no concrete
> deadlock among the current holders, so there is nothing incorrect here to
> fix, and using the serialization the driver already has is what keeps the
> backport small.
> 

I agree with this assessment. The change to the locking is something
that we have been requested for a long time but its hard to get right. A
smaller backport that addresses the issues is better than the large
refactor when it is at least as correct as what was there before.

>> This version had to switch ice_vsi_sync_fltr() to clear_bit_unlock(),
>> but other holders of the same bit still release it with a plain
>> clear_bit():
> 
> Fair, and pre-existing. Both VLAN ndos write current_netdev_flags and
> reprogram promisc rules in their section and release with plain
> clear_bit(), which is already weak against ice_vsi_sync_fltr() without
> this series. v7 tightened the one release the handoff depends on and left
> the rest alone on purpose. I will send the ndos, and the full conversion
> if people want it, for net-next.
> 

Yes, that work shouldn't hold up this series. We'd of course welcome
further fixes and improvements if time permits.

> Thanks,
> Petr

