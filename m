Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF20606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 08:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IwhBSaUR;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glFrBu8b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 097D860786;
	Tue, 15 Dec 2026 08:39:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4SyDKqq4AqaL; Tue, 15 Dec 2026 08:39:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FD59606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797323953;
	b=CvOuCHPRUQ+VkEL5x2LPsNPzCZ9Hh4magCaBIUoJc3IhO6Lo7HWoR60CbaTfy13KzI4f
	 XWPZbQ3EkwKEWeSUrwDscm1k8+0UJ7UUANo1zct8nNi5u6MLwUFmDia5C/S26WS+Pqh3a
	 oJPpXBtoYNtx7bWREswsJK4ABwBkrvqccsv2Xlo8zK8y8K/thETzfab9NPQfb0biTo9Fd
	 kz+ol58GQig8zk43I9cjFmQRWdKQHtBc2AHWQBuatmYE3aa8VPUewcdd4IzFXh07jBI+Z
	 qAP4122/a+SHBThSZ2imtCicBZB8xJu+3tIfX7HtqFkS1shIcZLr3Bk2Ik/5kJ7sm4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323953;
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
	bh=2L5Yp+M6MCV4Urt3ivlK15tqvRPvsqEcVioQJcgZ4BM=;
	b=Jdd2mjdV7ZC6OxI3jv7TI9dtCCpkB+pkyrc00CoE8mkVixxh6lKR57DNe4uGHhsR86br
	 JUBfCXcgETmUk0j+c7tkhg7gmNL6Kw+1iM9mVz7xOSUQ30fTqcT+b39wRA9GOtLBuBdua
	 ahN69s2LLhyRY97pbXl95+TTPdPI0XT0mMi7fOwTLx0aZETflJyj8Zp5SGCIvLK4iKMOM
	 dkOFNUf0s0QaCEpjZ9dU0dkWls8eNEzoKHrofoHv3bnwvY3jBmlFWX+k574ls4oja56zU
	 L8bGKTKBEryelHKPkyJa2hDGVCPfEwhW32Qc/ksH6DMlQ62UuSt4WeZZk2Fhmm6m0Jw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797323953;
	bh=2L5Yp+M6MCV4Urt3ivlK15tqvRPvsqEcVioQJcgZ4BM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IwhBSaURv/4AX6ANEcA+xH1XmkqKkdOfbOM/u761GEh6Xg1ILEMHBqu8l0cANWIok
	 u3nMDpnEgZRBta7asJsBcsxROFBanhIyewsQK4GeAg6GOl9oRL4fYwWMcXljQsp9h/
	 /hwmsGLWrVM7/PJy6YBvSWnJYp4VepyVMV2c51iY0hxBd9zfC8T494JNQ2cH6JwDIo
	 K3FjG76yH5TJyAEk6TlYz3NkcvqAzirJ90zGDvmQiOGQ+KpukN0Xg+J0a/iJHMxTnM
	 OoEe90/9GkKo2tRs6y4MrEC0qyIEalSQ6bu6jNhRm3b/CUH3RRbLlx3yskEcSD/bRM
	 wB9M+4Gf4HLMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FD59606D9;
	Tue, 15 Dec 2026 08:39:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 19F57D3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 08:39:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0B8034005F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 08:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IsE_9CQ6Oe4q for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 08:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7050640042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=glFrBu8b
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7050640042
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 08:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797323949; x=1828859949;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2L5Yp+M6MCV4Urt3ivlK15tqvRPvsqEcVioQJcgZ4BM=;
 b=glFrBu8bTWJ81eRbb6hK8ORSiJ6iXf1r1LehqOlvRHJATu0Sm0EUfygp
 Cuwj9H8glYl7JWAYLu3Uoejyd+QjFV7ZiqVUj3AoTaLwsMpRfjkLo5dc2
 BOrot3mccNHoFdEQECknLmso3vN/XcXcg64pjxQuZOjH6gh9HMDAyW5EW
 0ewRB3KxSDDGn1O3QRdx4w9lfl9WhUHzFudbS1WNpxfmqBFfcQfpRI52/
 smWLducqaEBNE7HwXguuLy//ngZuPqbIvDFz1j0a8ZhaTh2OKOhnOBaVI
 AB/50KsJV4W7aECMOFYP4ksn6XHpJ1NJFtSRm2NhiDuVMRjukPYAKHVBv A==;
X-CSE-ConnectionGUID: WsLORY4FToyWhvM/LvTsLg==
X-CSE-MsgGUID: r/H53zsVSDGfCJvFaimHqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6366110"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6366110"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:39:08 -0800
X-CSE-ConnectionGUID: HzWSXqnwQ2Oskqv/D+c6ZQ==
X-CSE-MsgGUID: 3FNmeU7IQCqM+CPewDeBeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18554770"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:39:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:39:07 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:39:07 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.23)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:39:06 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SA2PR11MB5115.namprd11.prod.outlook.com (2603:10b6:806:118::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:39:04 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 08:39:04 +0000
Message-ID: <f5eebd5f-b634-4b3f-b49e-0be37a0ad622@intel.com>
Date: Tue, 15 Dec 2026 09:38:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: fix stack-use-after-scope of temp in
 ice_sched_add_nodes_to_layer()
To: Ian Rogers <irogers@google.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>
CC: <llvm@lists.linux.dev>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
References: <20261214181219.525367-1-irogers@google.com>
Content-Language: en-US
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
In-Reply-To: <20261214181219.525367-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB9PR01CA0029.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::34) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SA2PR11MB5115:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fdab436-2e59-44f7-05bf-08df5a86dff7
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|7416014|23010399003|1800799024|11063799006|56012099006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Wfn2Pxi/etMfKsFurC5lwOtoORgAR99wnXrTzXyjLmPyNZGIwwSZM9oMh+vvqEgDNw0DvRpd/Ma7p2OoyAz32zvbHQknW2fvE2Bq+bsnPxfLZbnKvBSdk6UaNAiyV6blZmxNX0HBekgx6aEljofUbsS6amnV27YSDq/uEHW2vUOIxNqiZGfJ2nRbN9emVrc1NQn3dr+yY6QJaYycd+G9MUWlcK//ngB2gnZusbhX3L1Bx4PYYftzkLd6VoQcBLwNKU4G1K3hK5rlVCxamE24+NajuJ5XCdzDhvyUQ2hyUVXot/XvKsbxsiS/2WBbDoEHfjIE2Iuwj6EnctNQyZkYCOwY2CDfnOVYB2WJ7K1pOWKiclIPElvawrc+9wg1K/oAohztmiRacwxqsFoLyZ5/WcRinKvOdZ/lpXDQ5mXW96ABiCy1vILcEnVK4Ab4PY5uhZnLXjU1R3LVEgkLtd274QUNa87nAxna4A8U1SGuU8WtT8nwro1kxqh9pujjmCiEGw9T+F3pYquhOrsUnDssFW89w/bJNviGw9c2ta16mOqC25G4z+fe0Ge8i4D0yEOvV9asJnE+kMQttXdGjcxzPeU5Zfz8hQiBAosjl8Qc5Rjb3rloN5jkaVsBuM+AFTSIUgct6tOHfs0evazjJOzQ3Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV3PR11MB8508.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckhmWkVZMkhsM0FWOVRYSFFoVWlIK0gwaXhGUUFuM3BydXJyV0NDcHdBc0N4?=
 =?utf-8?B?M0JXR3phcFRYTmRZdWpCbFlGUy91VDRvdkZiNXZuVjN0VEg0OXZPMk5PZENX?=
 =?utf-8?B?QkNlVHFvb3c3MTRjSlQrWmcwb1dEZC8vRFNQazdmdmt5cG83ZXRyb0h1T2lj?=
 =?utf-8?B?TGg3UURFcUFWK1lGWDh5TEl6dk5tTGJmaTJqbURsMk05SGhVQVRBWjJKYTVu?=
 =?utf-8?B?aysvN0xZMVNheUt3dHQ2ZXVNbFJwUEIveHFTaXQyZkdRTHlJRjBIRkljRW5h?=
 =?utf-8?B?U2Z4SUFJYTNKZmNHak5ybFV6T2plaHdwVWptSVlHR3NEZlduT3hYaWlHeW5X?=
 =?utf-8?B?WVl0SjNta3YzdFY1TWl1dkJFcmhWNGlMZFFBYlJheUs1Y3FrY2h2MzBoUjBP?=
 =?utf-8?B?M0hvQkxiQ2tmR1V0dkh6UmowWElyZWp1c1dmRVdDcmVGUDE2bi9ueGtxV3ls?=
 =?utf-8?B?U1dGUDR4eno1U0tiajlvWDB6Y1JibFhML09RMWpUU21kSFRhVHRlOGpydXpF?=
 =?utf-8?B?MTlDMXlBNHJMcTJ6cVR0TGRreDJpbmxEZzFaamM3aENXOUZSU0VBalA3cWc1?=
 =?utf-8?B?V0hYNFpoNlRycU1LdWVWWHN0L3gwWEhIQngyWHhoaXo5Mkt6V1ZSSEE3aGlS?=
 =?utf-8?B?UFNGZkVWQ2I0WW96bTNwdzFKRmV0MHg0ejZVLzhMVWdvU3k0VW1OMXBYU3M0?=
 =?utf-8?B?ZHFQQWgxbjRZK1ZZYXpuQnFDclE3TEZnNE1xWDF3U00xNmJTZDNLVU9OMjRn?=
 =?utf-8?B?RTVHZHhlMm9LLzRzMjFUUzFRVjFqZy9pRTNNYzZRcnowYXZtRlpYb2dMZ2Vy?=
 =?utf-8?B?VnY0RVNyYndpeGtrc3Q0SnhvSkczYXBzT2NuZXR5Wnl3bHJYc1BnT2I3TllO?=
 =?utf-8?B?UGg3dmp2WVFrRHlMM09FQ011bUJQcy80OGNtd09DS0xyTUFvUUNXNWVsT0hV?=
 =?utf-8?B?ZC9uUW5IRXVlZm9raFVoVWVPdWpIeUJoWi8wTitsTXQ2ZytuRmpKQkJpTHZ6?=
 =?utf-8?B?bzFkczlsa0NLWExTc3FkZk5LTyt3UG1pTElhNUUzMEJ4THNLQ2VqamVnaXdC?=
 =?utf-8?B?UzQ1STlSWm42WGhjTlNoWk1hNklPVFVLdmpETG1nWEl2UVlycGpMMXAxSys1?=
 =?utf-8?B?YnpnVkpXTGZHb1Y0SDUzY0dSSWg4TjYwVWJndlFOUFBWZlRkNHhDZjhqR3lG?=
 =?utf-8?B?bXR3bVd2eFJUa2tWbmZKdTJnMkhPc0UvSGpHQ1FOcEhySkpKNGhkWm1wRlkv?=
 =?utf-8?B?MlZMeU1sOG5iVGc2VDY4WDdJT1dFUUM0MUdvZTdFOWlIMVF1YWZwK3ZMYW8v?=
 =?utf-8?B?d3VhaDVLM1VxTE95bDJTNVV2dDlQRG9FSzVFcVRRNDUzL21VaXFwck5zS0da?=
 =?utf-8?B?UUxrTjJxOUZRUWg1T3lhRG9VVzVCNlNVNk5HaGxsT3RtaTdTK0lEM1Irc25G?=
 =?utf-8?B?N3V3QmNXdlZ2dW1XeC80OVVlZEI5VVZRbFZXU3J2MXBuUmtrcnM0Qld6Ykl0?=
 =?utf-8?B?anN5MXFoZ3g4M21UQXJ5N3ZRODViakMvMkdlSVFwYjJkL2hWN3R2QUNsUWg3?=
 =?utf-8?B?YXJLbTJNaXpEaEVuTnUycUdhd0hlb0NZak5WOUFkdFBlRUhnZm9aZDFGbnQ1?=
 =?utf-8?B?VjdiSDhQYm12dmFoaE5LZ0NDeCtMUG9VQ2ZaTVhPOWNBdGZic2dXYzJKQXFy?=
 =?utf-8?B?OUQrRnBSckF6U2ZiMVFQRUZYWkhjVzhvejh3dWhMTVBkY3BZY1RzclNhalFq?=
 =?utf-8?B?Um9sRThNUEUzS1grL0huQ2xCQlJnRU40U3o4M1liL1hBN1RCUlZXY281d21j?=
 =?utf-8?B?Tm1GSTlDWXNLSmNwdGlydUVuMDhjV3BUQ3I2WWxhcElJelhFZlEySDU2Nmkv?=
 =?utf-8?B?VTlLQytIL2x2cmdDaFBsandqaE5QazlkalJub3VwQmpjTVlsM2dXTFd4REhr?=
 =?utf-8?B?MXAxejFtTnFnVzd4YnJsRlFMRHFoRGtaak5OMEJNUlI3Z3FtTzNpNDVxNDlI?=
 =?utf-8?B?T09GY3pnekpoamc1OFFYQmtXQ2c1ekZlUE0vSjJSS1pOMVQ1U1FIZWdmQTdX?=
 =?utf-8?B?Qkl4b1N3MnJzTUxrWVBSZnVQbXcxeFp1TVIxdXlBVmplSTVBWUpHaFFpQi9P?=
 =?utf-8?B?T29QdjFTRHh4aWJ0N0hPRGFSNFRSYW1HWklOMC9JQWpoeFVvRkxSdE51NFFP?=
 =?utf-8?B?QVIrVEhYNjRNQTRXVGxOTHR6aXFNbFVkdE55OWFwQ1hxUlZjVDYxYkhYb0ox?=
 =?utf-8?B?VXF3SXAyOHhhK0ovWEtHR3I4U1dHNzdVVFFHc1cvTEtZOW5VaStkWkRNL3BL?=
 =?utf-8?B?cS84NFA3TkZLY29IdHd4c0NIaTl1bjBpWkxPYmthb1dnZGZ1ZTRpOGtTeHBs?=
 =?utf-8?Q?sLiU0o6WJfZCVilc=3D?=
X-Exchange-RoutingPolicyChecked: kEg55aB5W9oAqPyHqqS6fWqTcgKILHpPxSI7+bYX8ISiqg0nXGV3tLBH+m3wh7vQmQr6kFnEuM0HxuQkoM2kLda0i32JueDHn/ss9WG43klIyGBcUk1KBvbBTGN/bANaG7vk9Csh8grBMOYMoSwYNHtwqeJH9AgRLBEYZk7pXLj2anFV25vljF7jq+nMIlDGYQLkoIA2g5cR98P5X4SY6GbKHEg6tNoCAWxsAvZppCgXzr6e8SH0ht6uU00C045aJ68YBY4z0g6OQ0Guk11+oX1t0KQFMBwg+FggrXjlAX/rEO04IJHmdOy2JuyacipLVJmMR8zCnSxgj7GjU7sv3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fdab436-2e59-44f7-05bf-08df5a86dff7
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:39:04.0713 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gadZMZbfWxpgn2PZEQbiKs0UYrtTrHb8OLdJaIntdH4za8VmqlofIMp5X++5bnWuCFPE1fXMzoWvm31yv/W9CP0LC4jHauglYfIMwXnQjUc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5115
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 7:12 PM, Ian Rogers wrote:
> In ice_sched_add_nodes_to_layer(), `u32 temp` is declared inside the
> `while (*num_nodes_added < num_nodes)` loop body, but its address is
> stored in the outer-scope `first_teid_ptr` when advancing to a sibling
> parent node:
> 
>      if (num_added)
>          first_teid_ptr = &temp;
> 
> At the end of the loop iteration, `temp`'s lifetime ends, so on the
> next iteration ice_sched_add_nodes_to_hw_layer() ->
> ice_sched_add_elems() writes through `first_teid_ptr` to an out-of-scope
> stack object, which is undefined behavior under C object lifetime rules.
> 
> Hoist `u32 temp;` out of the `while` loop so its lifetime covers all
> iterations of the loop.
> 
> This issue was discovered by Clang's -Wlifetime-safety-use-after-scope
> warning on an x86_64 allyesconfig build (audited with AI assistance).
> Intel E800 hardware is not available, so it was validated in QEMU
> (x86_64 + KASAN/UBSAN, with ice_sched.o built with
> -fsanitize-address-use-after-scope) using a temporary KUnit harness
> that mocks AQ add/query helpers to exercise the sibling-parent spill
> path: disassembly confirmed `temp` was 0xf8-poisoned at loop-body exit
> before the patch and stays live across all iterations after the patch,
> with multi-parent node addition passing cleanly (no kernel selftests
> cover this driver path).
> 
> Fixes: 7fb09a737536 ("ice: Modify recursive way of adding nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

thank you!
code w/o your fix is clearly wrong, and temp just happened to be still
on the stack

Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

> ---
> Gemini helped audit the warning and draft the patch.
> 
>   drivers/net/ethernet/intel/ice/ice_sched.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
> index a5c7a4e1ceba..befca4e49377 100644
> --- a/drivers/net/ethernet/intel/ice/ice_sched.c
> +++ b/drivers/net/ethernet/intel/ice/ice_sched.c
> @@ -1069,11 +1069,11 @@ ice_sched_add_nodes_to_layer(struct ice_port_info *pi,
>   	u32 *first_teid_ptr = first_node_teid;
>   	u16 new_num_nodes = num_nodes;
>   	int status = 0;
> +	u32 temp;
>   
>   	*num_nodes_added = 0;
>   	while (*num_nodes_added < num_nodes) {
>   		u16 max_child_nodes, num_added = 0;
> -		u32 temp;
>   
>   		status = ice_sched_add_nodes_to_hw_layer(pi, tc_node, parent,
>   							 layer,	new_num_nodes,

