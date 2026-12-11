Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376EF606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 21:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8DX1cGzw;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JoQIAuvO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A9AD811C3;
	Fri, 11 Dec 2026 21:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YhrdR8gBL3C0; Fri, 11 Dec 2026 21:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C40E81237
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025151;
	b=qC9xPt/V4IRmTi5PPFxTSLiFdZoPzhsdPxj0WtlH2ldmx3Yb2tm2GKp4ObwzrJDD7Re2
	 JJeV4mdbpMJXL/CMKRRC/eoKmtcW9anSzhDG+RbZ5PLTQDZqaKqXpe1sqfhR7Uke1g7Zn
	 comInw9BSLq6X8R/w2rLqWR65TC6y05cNLJYH1rndZTPoeIvadyj/LvSvBEzW0id29Rhu
	 40rrsTM1MLPftV/icpXNajGSEsqj0dPqRWx4OYmlcfCz/E3wedrASEailSlmiLpKRrpoh
	 lg6I5364fHTTblCBwRc7Xhj54Vyv+d4Eazgofi91tMuK96dKYC9Sk3dE/GxwS4iteKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025151;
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
	bh=jE9d6PzRHngkS0FUIvsB/gzcTaxxifjgDNBkE96BLZA=;
	b=qGMpnRvGPHyYN7fFd1u9WorfbxvHn4ks9iatci43/fwsJdBmdemW/cW1LNkCh5ewUgtQ
	 OeSfUPjfTBQljEwq4XFSZOFYCLS89Mwn1D2KokF+PaErXp4quKs+qHgFIsB3+NOAgdRj9
	 T+IPSKkr4u+bqtibEtYGyn9YtI0qvvMG4irH7moEevTboXSYyATq3I5o0Pt/hu/6PnhCK
	 6eq4hETuWbTvKA3C50qS7CVyb28fERRBub1Ep+uAb/hM2g+NjqC3iAGQ37TIeNPDSOFyH
	 +jFoVmLbWe0rJJeMHEnYlgXJG1ttqVEQxutAisYOctE5qTMsi8MwQWgbbpuwDAJDo5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797025151;
	bh=jE9d6PzRHngkS0FUIvsB/gzcTaxxifjgDNBkE96BLZA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8DX1cGzwlR82TgO79F5f9cOonLhaEs+VEuLtZIYXMg2V9acflBfJjFJpwRRYW8vQJ
	 tmF1pZPXELq4rgeIRjKTg5gdPODltYBpF1DKH3oy6q2Nk6DHtluAj1qkVYaYpZOnQR
	 vl5W6PI0EIcZr3+lppLQ3Pakoj71VH3/TdXmuXSfH+QgcK1H3LyDTyPi3guYCZpHDu
	 lUxJaYeo0tJ2TFCOepMnMWp9oWG/8SHt+g5R8t2ZOYSJC6aZAaISb05vo/71UoyhKy
	 IZjNMARRgtop4ggS56NrzwAdVv2oOUant8TB17cdAmEiemuVs76f9ymYqeA1kUSUsA
	 lTlePqFKeoUbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C40E81237;
	Fri, 11 Dec 2026 21:39:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 58E6EF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:39:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3EAC840149
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x0F4TmXSBe0X for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 21:39:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3EED640111
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=JoQIAuvO
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3EED640111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025147; x=1828561147;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jE9d6PzRHngkS0FUIvsB/gzcTaxxifjgDNBkE96BLZA=;
 b=JoQIAuvOh6ZXGLv/hE+Q6x1MuLzXjI1HCvSpDaNfzCSkz5kYaeg7dWlp
 d3BWkU5qOibXrdBobYYolXeDuvOQKH7RaTv0dhAWVjFQhfTz75rQbtzZl
 nmnGjVlO6Xt08N5/3JovecMxK6rLlwRINFx3lHuDH86Yco43QTi+nEMjb
 J0sy0YiMm7o1Q3mHShexea9eIBDp/MHRSqUnf5ZPfu+2ulsieJzRf2STB
 XcOOkTftcvG4is5VOaQrZ0K6bbrXSHFirQtqP3oKSnk91rwoDp3FfaHkN
 c8bCdPNu4SW3kVVzXQYxAsmT1Tp7x07nm4Nvu6k1phmuGwnMjb3qwBc4s Q==;
X-CSE-ConnectionGUID: QZzVpYxPQ5ONQGYdJ/6Rbg==
X-CSE-MsgGUID: VZyk2avXTb+OXPTsg5e+wA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6034283"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6034283"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:39:06 -0800
X-CSE-ConnectionGUID: n4Qwy49bROSykCoopKlKkw==
X-CSE-MsgGUID: gt6PFXFfRROkzKHeGE0LXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15934170"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:39:06 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:39:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:39:05 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.40) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:39:04 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by DS4PPF240F42FB7.namprd11.prod.outlook.com (2603:10b6:f:fc02::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 21:39:01 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:39:01 +0000
Message-ID: <942f5512-7ef6-4fb0-a65b-dee26fb941f9@intel.com>
Date: Fri, 11 Dec 2026 13:38:57 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 2/4] ice: do not leave switchdev mode while
 subfunction ports exist
To: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Aleksandr
 Loktionov" <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Wojciech
 Drewek" <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jesse Brandeburg
 <jbrandeb@kernel.org>, Patryk Holda <patryk.holda@intel.com>, Rinitha S
 <sx.rinitha@intel.com>, Aaron Ma <aaron.ma@canonical.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-3-poros@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261202071642.2527605-3-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR04CA0012.namprd04.prod.outlook.com
 (2603:10b6:a03:217::17) To LV8PR11MB8462.namprd11.prod.outlook.com
 (2603:10b6:408:1e8::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|DS4PPF240F42FB7:EE_
X-MS-Office365-Filtering-Correlation-Id: 437e6df1-c913-4d0b-880e-08df57cf2bac
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|366016|376014|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261021121427099003|10067099003|261022075727099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: mV9BRGk6nRImL8CV4N/M5bU2I5quG1ZE9X4L77NbPkZRWqkEDnmrbllyjT/fOCaOeoGBxw8boSLYs266IRWIYI8xRXpjavCvJEUw1wU6o75KjnPID3nWpGmWYnO3X0XBbPGTf90tlNxwLQmPPWWLkM/IeDcvkBKw4302hXNFjPcFP5Wy2nXpIFchX+q+XqT1aJnjLegsT1hk9G4zU8go3lWicf/bdGFjjzng+Lt9UvMgHr60m7dpwdeHchn1g0L8d8RC7Sb9QflACYYxiUcjhI/Ijzd/5WKXNhYOC9qcWLHPXbN2PdvlN9YkMrSkbajUR8sSgjSmDgwmBeluni2IM2N+7FT/VfQMJ5eFq4IFQSDWIpbl5vKs8P7aY+mNCj/uLBtHORJptTWf4cIh4Wy2md1/3gZykWVlfey8+tybLNXM0HC6vWJ1Jsyu9Y7DVgsEDuek+eEpXDLMFMIg5IfcyKSqs2YMHt8Vts6q9KDNMbgO225wJ31nKVKmP5ySB7RZ1+No0fsvcQRo6rJLOlCmv5amRKWHB8XBtS6/zIQNTPSEcYyFtO6pRuS+R8CGnc3DqInv1cW3WHtjBquQXs/f885YxB38wmChDzi7X/Hod5/sgYv8jJN5DzT2YrPcxwcu
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR11MB8462.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(10067099003)(261022075727099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFFIWW9xNi9yT1VjekxaRk9tbHE5VEtOK0NwYlR4cE0rVkFBZ0c3VGlZcDVt?=
 =?utf-8?B?ZTFpbGZUQ1VGR0J5Zk5lcEQ4cEZJMTUvMkljV2ZlVWFmd05BVFA0N0NZYitu?=
 =?utf-8?B?cUVzQWJJbkdqV0hPeCtabm1YLytlaDh5SlVZTDlSU0hwemJweUdxSFV6WVE2?=
 =?utf-8?B?UHdSZDlUMm9LVG9NQlZybDhMdzU0aGtZbVE2dk9iWWhEVnQ4a1dicHVTRHlr?=
 =?utf-8?B?WEcrL1pkQlF5dmNJY0tWSk1NR0xockJnN0tCNzNBUzQ3MXh0bVNvTlE4MUtt?=
 =?utf-8?B?eFVqOXEwNStPZHBGZHBBVkVwL0VEdWlLc1FsQkIzMW9jdStreE45bVhTUzBE?=
 =?utf-8?B?OE54eUtIa3Qxb2ptZEE4NVRFYUtSZEhNeTR2OVdOVmRLM3Fxbytvd25FM0Yr?=
 =?utf-8?B?WVcvN09ZNVYxK241UXUwVkgwb295N1dzekN5eFdEdGRodGVhdHlUVzVsOGR5?=
 =?utf-8?B?UHhmYTZEVm5mOXRQYndvRkg1OFBTRUhieXdad2kzcGFsajhvSTBMb3ZHcmto?=
 =?utf-8?B?OHpSVXgzVmZ1azNwOEp1ekdPUGRXL1A3MGZ5dlZXUnR0SGRvNThDV25oNW9l?=
 =?utf-8?B?NUlkbnl0elJaK0svM0Y2RTJaSlBlbVJoa0kyV3dseHFxVkVJTzN6YlBDcWM1?=
 =?utf-8?B?dHh5U25YUE5GOXdHLzFsaUtPN0pVbUQvcXYweHVBOEhPWlh3VlROc0xMK25r?=
 =?utf-8?B?aGNMS2VBUnJFTit3eUw4OWY2SlNTMEQ2WmdpcnZnditqbEg0Qjd5aWF5S3Ax?=
 =?utf-8?B?Ukcxa1BVNmtLcTdEcUtEZDFCVjlEYmNBazlxcWIxREdyUEs5em03Y1lralZV?=
 =?utf-8?B?MEVVSnVnR2lvN3RidmM0Qms2Y2VoNW9PTC8wSVByQktiMzZPY3dUZnZCei9U?=
 =?utf-8?B?YnluandtOXlFM0E1ajRWSHBvbTZYWlA5SWp4V2xoWHNsajFGZTZEdWlHeEJk?=
 =?utf-8?B?dHFJKzdQUXlWTEFQdENzLzJkVytSQkcraDQwN0dtY0NIT1hWdFlGVTNucVpE?=
 =?utf-8?B?dFB2bGNVSWRWUkJQMzVwUjh6cXptUWMvRUJibnUwMFlzWng1ZjZmbUF2WUdk?=
 =?utf-8?B?dWlnOXVIRnRZZGxQM1dLWU01V2ZMdVJaUWQ4MHgrM0kyZEhLNnN5TkJTZkJM?=
 =?utf-8?B?bzExRUh6R242bDdHSFVUSXdmMm1VOW9DOEcxQ3lqY1NhT2N3cjdnT1J6T3Rm?=
 =?utf-8?B?TDlLRXVmMXNpVEtSNEkvT1QremJuMlZPL3RQRUdvNnh5MHRNczc5OUJISWNn?=
 =?utf-8?B?RjYxampGSUxVakFrWFluWkF1ZlNMbnNvNUhjc0xQdVQxTVQxNWNRMDJLYU9V?=
 =?utf-8?B?K25VTFc3WksvZERKM0NRSlF2VWlWMXNURWFGb3IxbmJaMG5wblNaZWFJZ2pL?=
 =?utf-8?B?a1FJa3RlS0svQWlJYnRTb1lzWlBvdXdYZkVsUzJtbEpYR0NmWDRrc3YvMmlw?=
 =?utf-8?B?YTdGaTE0UjhjK3dqbTQxU3R5UnVNazZmSUxjeHF5UlRGN1YrRythaTZkWmpj?=
 =?utf-8?B?U1ZOV2ZheTJkMFZYeEdibDlMdGIyRU9qT3FrVEh2NHplUG5YNHB6UnpEamlP?=
 =?utf-8?B?R2E4emcxZVZkREJ5NW1lVG1QZnhoZHUwcXlnbFdiYTlTMWx2akVCTWxGR1cv?=
 =?utf-8?B?NUMyOVRTbjBldk9sWWhWZkk2Qk9WV2trQWRMeUxSVTMwUjlCdEl5djQ1RlZN?=
 =?utf-8?B?NDA3RVMyZjJqa0VyUFAyR0s3QmdqZkVjKy9uSXdOaG85OWN2Syt0dkZwQzhR?=
 =?utf-8?B?WXEwVC9sc1FOUzhZWTFjMzdvcC9NZzhWNy92VktnRDcvMGd5dHlWRjBFT09o?=
 =?utf-8?B?T0x6eUVlWGI3dEhLc0lSYzRlOUhkaDE3MklhQVlqZ1VKTXdLa3FNNXQzKzZX?=
 =?utf-8?B?c1hmVm5XSDZPNjhSZWlDeGphaitFTUNQZk1kbmhLRGVYVjJJY0JzLzZrYzUy?=
 =?utf-8?B?WmNyd1RGaG5ucTh0L1RSQS9NdWg1d2lZUXMvZnZ6MTdnSjFON2czSWJudnB0?=
 =?utf-8?B?TGhVZzhicURSeUZlcVpkYmtDYXIwSmpVSXFpdXlWWmt5M0lEKzdUaGpGWFIw?=
 =?utf-8?B?MklEcDNmOXhKeUt5aWVtQSt3Wm15UzZpT1Q0SUZjQzdiVTBZOUdZK0hObHRj?=
 =?utf-8?B?b1ZJNjZud0lmWnFNWEdzTmE0L3MyQ0Jic1RPcDBibDZobG8yRnIzYUZ5b1pL?=
 =?utf-8?B?bktOalpiSnZzc0xzN1NiZFZBQTJuR2ZmbGRteXhaRHhIWVZBNGp5clRQWnhn?=
 =?utf-8?B?OWo1Tm1XRlNBVVBpVzJ3YlpRcUY1UUJGVE9JcjRsOGNUalJUdDRILzkrL0JE?=
 =?utf-8?B?bnJRMy8raG9rNHRSbklyTVc3bG85dGVvOHdQWXgwOGh2WU1GS0hyZ1Q5eHZQ?=
 =?utf-8?Q?YWTjmCoETTQCufkc=3D?=
X-Exchange-RoutingPolicyChecked: QrZwcsX8apREyQMndQBclHzFS0ph/H+oQnEdHzcW1bmrxnuLiP62mMp9Qwb41QuEFd5+t1l6//Kx8p2ndsloLH5ruXc6obQytRHQC4dQNY50zXdoS26LdQvmQ4GZE1bY4KRdNRb2FFOzsv4BU/WrQYH4xWgfT2+tlZLOVd6JZPh2B9OjgDFsaMNsig3zyU/3x90WU95FxP7J8kMQr2MIwuY+xjFyQYRG/aZRA2RHKu80DxciVoqSmGueGCkqHlcv0FU0DmfUSwUhP8OloZi4Th9xdC9oZSyPoZ+rXKAZd9g5Hb9DHug0srY5MYAOIrTm/Q2c7FfRd/oXlrluT5o6qA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 437e6df1-c913-4d0b-880e-08df57cf2bac
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:39:01.4487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HOyfSWEBglzywD8VsumOOFVuFKkkJ2fPFNjlp0oOxZcq3re9w/XJUfzb8VxyowUr0iMdXik8a1BhOrHPc9XHDVthkF8FwKQ5WN8rH4n8eS8=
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 11:16 PM, Petr Oros wrote:
> ice_eswitch_mode_set() refuses a mode change only while VFs exist, but a
> subfunction port has a representor and a switchdev session too. devlink
> core usually refuses the change first, because of the devlink rate nodes
> the representors export, but ice exports none while DCB is active. A
> switch to legacy then destroys the representor xarray under the running
> session and the uplink stays in its switchdev configuration. Deleting
> the SF port afterwards frees its devlink port while it stays
> registered, so a later devlink port dump reads freed memory.
> 
> Refuse the switch to legacy while subfunction ports exist. Check
> pf->dyn_ports, which only changes under the devlink instance lock held
> here, while ice_sf_dev_probe() can change the representor xarray
> without it.
> 
> Found by AI code review. Reproduced on an E810-C (FW 8.1.1, ICE COMMS
> package 1.3.55.0) with the firmware LLDP agent off, without kernel
> changes:
> 
>   dcb ets set dev $PF tc-tsa all:ets tc-bw 0:50 1:50 prio-tc 1:1
>   devlink dev eswitch set pci/$BDF mode switchdev
>   devlink port add pci/$BDF flavour pcisf pfnum 0 sfnum 88
>   devlink dev eswitch set pci/$BDF mode legacy
> 
> The last command succeeded, the representor netdev stayed registered
> and promisc off no longer took effect on the PF. Deleting the SF
> port then returned 0 and the next devlink port list read its freed
> devlink port, KASAN reported a slab use after free in
> devlink_nl_port_fill(). With this patch the mode switch fails with
> "Remove all subfunction ports before changing eswitch mode", after
> the SF port is deleted it succeeds, and promisc off takes effect
> again. No kernel selftests cover this.
> 
> Fixes: 977514fb0fa8 ("ice: create port representor for SF")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v6:
> - Check pf->dyn_ports instead of the representor xarray, which
>   ice_sf_dev_probe() can change without the devlink lock of the PF.
> - Refuse only the switch to legacy, so an unknown mode gets "Unknown
>   eswitch mode" again.
> - The message says what deleting the SF port does after such a switch
>   and names the use after free that the devlink port dump then hits.
> - New title, was "ice: do not leave switchdev mode while representors
>   exist".
> - Dropped Ivan's Reviewed-by because the check changed.
> All after the Sashiko review of v5.
> 

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>

> v6: https://lore.kernel.org/all/20261130132107.1177185-3-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261127085714.1207361-3-poros@redhat.com/
> ---
>  drivers/net/ethernet/intel/ice/ice_eswitch.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
> index 6e7bba4738989b..44ef1fcfc6e4a5 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
> @@ -356,6 +356,13 @@ ice_eswitch_mode_set(struct devlink *devlink, u16 mode,
>  
>  	switch (mode) {
>  	case DEVLINK_ESWITCH_MODE_LEGACY:
> +		/* subfunction ports have representors too */
> +		if (!xa_empty(&pf->dyn_ports)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Remove all subfunction ports before changing eswitch mode");
> +			return -EOPNOTSUPP;
> +		}
> +
>  		dev_info(ice_pf_to_dev(pf), "PF %d changed eswitch mode to legacy",
>  			 pf->hw.pf_id);
>  		xa_destroy(&pf->eswitch.reprs);

