Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2882A606A32E
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 21:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7JgcZ0zX;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=friB+9zY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03BA260615;
	Wed,  9 Dec 2026 21:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vYzQHKe_WXLW; Wed,  9 Dec 2026 21:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 385AE60A46
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852115;
	b=LKcyTy1VEVqGyv9zQrjgl9axIJMk2AyBab+VeibZGQXnS+iIJ62Yf/dylq+sNlkBzzbU
	 k7zY3WcjItbdNSceLpb2cfjaRC5qP31cAkbYZNweW5i/wQj/91SWhCuU3fpXFEVbNgouO
	 Vhu++3oQnYVueUONzCxiBK0mwF9OH7nRSxuVQAsljWNgaQKkGAQG0AuF3uzkDfcgk99cU
	 OSiRu96+ETJoWb3ZbmugFj/9bwf2zA6GaX2Vy+84tiVT81t14MedSjcfTmDmMarla1aGH
	 gf+cSHISUPJhaQWLYrLC9DIBp1kVQnsjJeIv6FVi2Akl+P7eoF+a4Iiog4mbyQ/GpdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852115;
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
	bh=NrI9DVrzIT8eamnnJOq6hwxHZvHh31/L6wcmVKgyzss=;
	b=TxGvJ7AARA2X/ytfRTAO0WurwhVzpGV3xZdHI3G85t5piav5iAvMwQ5T9fSb9BmEuCfI
	 OOUbO4FnV359rnCTAOsjGqUFHmoxVnojOMkkMEsOP34WX0O5WD0bSUlUhd5bbbxIxe+Ei
	 RkYIUb1LWMR+9Rhbbu5acNeIxJGlePrLe8NZwr0svrF8ZDkkx7XUjVNw/6xOkwdOrduIf
	 Eo8CMt9PcFSnNxi3ot5VJ5SDIii7FSnRnIo2BN7rqRr+NghY94LQJUPHr5pxQdEYql6vV
	 5ppRmJ6TapHxLBJOB/VOC1604wn05ovTN/pIAy3Fu3oNx1B1TNOzbTv9G31+mWCmGBQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796852115;
	bh=NrI9DVrzIT8eamnnJOq6hwxHZvHh31/L6wcmVKgyzss=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7JgcZ0zXM3RmvQFUzr2dtHaViJQI2TrVof5DynQbI7ul+6f0iePyCxHinVdIkSsR/
	 fp1lfHf3EQYBdM+IE6Buj2WZD1PAE4z54RHjwICeSE88bffduktvIkxamsIOhiByo/
	 JhSBt3zl0y72UT5rEFP4fO0rd+uPrYGy91iY+0B1UujRmVWV1Orsf0a2ZbOVSVF0kq
	 g52pdi5mwty/sN1QNAdYGl1tlpcWw1dZ5pB0ocBSPUFYRDKyncHO9B71hM0GbesmWb
	 U27keieqUah0zodLQmqIL8sUR0m1M7PlQyWfAp/pASN6dfqI8dcPd5YB5yoXjD2635
	 O56H6juU/36sA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 385AE60A46;
	Wed,  9 Dec 2026 21:35:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EB272FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 21:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E85FA81FE3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 21:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KhJO6zYa9gMD for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 21:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B1BC381FD6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=friB+9zY
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B1BC381FD6
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 21:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796852113; x=1828388113;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=NrI9DVrzIT8eamnnJOq6hwxHZvHh31/L6wcmVKgyzss=;
 b=friB+9zYR4VFPY/jYK9MTDAIyc4R9paCH3GeESkb0m0fI1FfKybyw8xh
 xGIx77QYlZds3yt0oY+Zz2sm+w96pGZwNYZuS7tYVBsooK0cIEz/L5iz/
 T6nEcewrNpXHZZ/CgdMyTl5PjmZmUPFi4t4s9hQVPY/xv7McHkkVkBNUV
 a6T3RQbkcewH9LKPOz2xEAo4gvFuqLBvZDdJWNmr/F2KpfaWGsNnx3lbZ
 W87deDlcpNDZrm1dblxOgimk7wXQizQFMteQbcxHOt8Q+SJmO8OJG3v9d
 AY2FT8Ss4YpPptf11dUPBqsjeqAgBR1nenqw91K/A6/SqB4Fglbtyt/3F g==;
X-CSE-ConnectionGUID: sht6e+/TR+SgSv5AGY2vJg==
X-CSE-MsgGUID: anK1NyZ6SpKarj6+5Ub35g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5864111"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5864111"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:35:11 -0800
X-CSE-ConnectionGUID: /C9w+zHGT+y4kN7NvsNx/w==
X-CSE-MsgGUID: HCx37M6sRfaebigLY5TFAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15356793"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:35:12 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:35:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:35:11 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:35:10 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:35:02 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:35:02 +0000
Message-ID: <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
Date: Wed, 9 Dec 2026 13:34:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
To: Petr Oros <poros@redhat.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>
CC: <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Alexander Nowlin <alexander.nowlin@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>, "Ivan
 Vecera" <ivecera@redhat.com>
References: <20261202211046.3007751-1-poros@redhat.com>
 <20261209101832.1108578-1-poros@redhat.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261209101832.1108578-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0355.namprd03.prod.outlook.com
 (2603:10b6:303:dc::30) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: 65171735-e358-4f82-7701-08df563c4811
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: nZ5Uv0C513NQF8+sgecnvIcxuqOHp+EFUOWHwYTcxaLXhJZlmXQ2rd6/U/k/IKerCn7vBe0UYOOJ0cgap8/8PEWkdlHiBbEBOpw+cs9chPIDBqauuKHGx6LVfbvwVqqOdQ1QfvGusi7NLp2fkD6wJuwHplr0r2yWznV6unMYB93AwzJz+cfBZntePsYjyy8QFT1NrNBWGagANcym7tTVBN9JK0kAC5iSokHJS6dfHYJMMpVEvAC2zdducc4TpXXwlI3Xtu/RGbSMj1IbtVJdJP+Hr6ZcYsI/Dr+xQ9I6uim2/mwlojOWXBZAo+gTsA9fr2m7etAER9CdNAGrB1RxsBILthVoQslRH6oe1I8vOiW4p58qTMULoAygtI4x6I+FBGxPgNog35DKFqQoTHjHVCwv9js7fOHAmvFRu6MZWsSeW4ss//AReo+uwE80FWD5MUALj6tTWNU0crAxYicntG+uZdsTggce7UaXZQSfWX7SyJUexpzGj90L0XHlPiNw1Cd85XVShKMYuhzcZj8bTdu6HlhNPd7ZTKWJA0AUHFMP8QGIfhEza6rj0wyCCHPjJGqqnqEET+XK0mLbFdEIKxg6faJ5Btph0O+Qc930tDPU5oTG/DX+Ef+1RN2/zu+T
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnJDc0FiaWdNRTB3RmttVU1XNWR6WnZoVDZaekpFVnhOT3ZWaW8yVlZrcndK?=
 =?utf-8?B?dHhNQjNHd0RaZ3FIKzdPOWJtNGhnMWQxQlpJZjA0Q3UwSU41Q25GTllRbS92?=
 =?utf-8?B?cDloVE41UTJXNENHM0s0Qy9JQTJhVkd5aXRRZjFBaUw2bGZJc2x2azV3NExz?=
 =?utf-8?B?azZhT0ZnVmp1L0JON245elBLbTFEWnN5UUl1WUI5MWVVY1NxelVKTWx0b25w?=
 =?utf-8?B?dE9vcEt6QnNIU2tnM21qMjlDSzJLWUFuSFk1V3QwZWNFenpWTmQ0YUlObXJD?=
 =?utf-8?B?cXFOUVJDcVl3dFc4aFdRUVZueHZab1UrT3lqZWY4aDd3bGtXZkNNaHpZTlBQ?=
 =?utf-8?B?RWYvNE9sV2dIRDlVeHZ5U3dPOXQyViszOXlvVWpjZnZEeEY5QWFHeTRqUjRs?=
 =?utf-8?B?cWRud21nS0Y3YUViRmcxalBDZmxINmIyeWdhdGprdGNRWUU2QWM3b1dPaFFP?=
 =?utf-8?B?SUZEUGk1cTM4emJQN09DMkRzZm9QMGNyZnV1N0VFVmhGeXhqendLTkxnL1Iy?=
 =?utf-8?B?YVI2cnNzZCs3bUJGRW9vRXNYbVhic0laQXJnMm0zQnQwMVU3ZVpCZ2dLUVR2?=
 =?utf-8?B?L3RRVFZ2RmdwNlQ5V2FYR1NLdkJkMS9INUxBZVgwbGtlN0xadTQreDE0cTgv?=
 =?utf-8?B?SkF3c0ZTdVpvMmd4TzV3Y3ppdmI1bzk0N3hOSWFUZ09hQ2dxaXRGdHVTQ2Fs?=
 =?utf-8?B?VGJGRmtjU0JnSlk5LzZYWC9uNFpLYzF6d2pTYm5TZDRpeDlaZTJzK0M1dkZl?=
 =?utf-8?B?Mkt0Q2MwVnh2cFhSaTFSb2RJNnFFd3RHV2RYL3g4QU9QZE5vZ2FVM3p0NnR1?=
 =?utf-8?B?RHZ5THlFdnQrY1E2ZVFXWW9TZmFWTlhSWnBHTytEYS9lZmo1ODVGaU9la3Nv?=
 =?utf-8?B?S2t6YlR2bzRJa2pBWDVFNXUyZHV4TkoybXAwZDR1VWFmMVQ4STRHWWxhR1V6?=
 =?utf-8?B?aFJ3R1RRMzNuUWhvU3VCZjZvTXVYc2R4dHQ2ZUxCWEtGSzV5d00yRjRmUGRC?=
 =?utf-8?B?cVYzRC9id2FLTkRGeFBIaFBERGdieEpLQkF0dnhmZ1RyRVd1ZFB6b05ON25L?=
 =?utf-8?B?ZFVONzE5Rnp1WFhaR25MSU9zWklBNS9RS3FaNjU5V0ZhSWd5NWk5RXJFcEo2?=
 =?utf-8?B?M0dOeUxCWWtTOElSNVdubFZCMjRHTTFDS0pZdFkxZGhuUS9mSWF5cDQxOHhR?=
 =?utf-8?B?d01FZDdCKzN3ZjlEKzhjQS8zUmRPQkNJV2FTYjh3WGhEQTVJQzBNV1AyTk8v?=
 =?utf-8?B?N1V6d1JjQlgraXdSd2t2cnByYlBKS1JSNW9nYlNpR2V4MTg2S1ZveXk5VmEv?=
 =?utf-8?B?bXdsTmR4R1NzRFlQZFhsV3ZBMGR2MEIvRlB6M1kvVmt6S3NRWHlIV2VkY0Vo?=
 =?utf-8?B?VGVYdjBvSUd2a0Z4ZmNyT2Z0eFNVdndPWXM0Mmhwc1Voa1drQVNZVHEyWS9O?=
 =?utf-8?B?RFE5RFR1S3lzSGIxTERoR1BuU0hOdkhSVHEvSm5DcXlHSzYwdStZbE9hVDVm?=
 =?utf-8?B?SkwrcXRyQTdjYnpScE1Pby9yUmlIS0lsZXNLcGRuWGh2NTJ2UWJUWlplYjVG?=
 =?utf-8?B?ckt3ZWxyZ2s2TTRYSUdSYVBERWtMSVdNNjdjNjdqM1doR0RyOUVTbkhQUkQv?=
 =?utf-8?B?VmUzZ2dITHQ5c0hZQ2hxTWFyM051bFo5c2NpOW1ua0N3eSsyalI3MXhqTE01?=
 =?utf-8?B?ZXFXczExYW9QR0xQNFE3aThkem02QXc2L01Ca0VyN25CanZ4eXhqcUdGQnc2?=
 =?utf-8?B?TFA5U1BuOE9wQzdPWUVuZkpxZ24wdjlSSGY3ME9MK2F1aGNiVUVmZDA0bTA4?=
 =?utf-8?B?NkxuMGV5MTdNWGhTVlhQUXo0NUlrRi9NaTdIRHBuOW91M2tNVnZUUk9WWE04?=
 =?utf-8?B?SHBoYjNhWUxSQmIxOWp2ZjVIZjhTb0kwSTdFOUxEQ1pjaEtONExXTFIzcnNB?=
 =?utf-8?B?ZW5CZytEZ05lcEZEWWVHbXZUalVrTTM4eFRML0YrVnB5VTE5ZnkrOUFPV2xU?=
 =?utf-8?B?WUVOdHZvTnBpbVZzQkZ3dzNDNFRjOGtldGZwYklXUDMxUUI4MjMwQW1SOFc3?=
 =?utf-8?B?RzFIaUsreTZ4dnZ3NFZFY2I2eXUxcnRHTVhaYTRQSThTdTJCVmxOdTIxdUNU?=
 =?utf-8?B?bE92T2EwNFJlaDZIa0pUdVJXaXR1SkpROXVTZHpiM0p3eWttem9KaEVmcjNI?=
 =?utf-8?B?OWt0djFTYzNXbzdhRzRjM0tuUjI0a29vd2tGUEE5Sk80RmNWSHhKaXhxdUNl?=
 =?utf-8?B?N3AvM3hlaDZLaUtTSGFVYjRLaHBlMm00WDc0dWFaTFByZ0VpWmx3SkNFaUl4?=
 =?utf-8?B?OUlrODg2RGVlOU5iQlVRMmVYbFB1SE5QNUNvMUppalZrclZkaGt0dUVXRTEw?=
 =?utf-8?Q?1Foe1+q2OQoYZBtw=3D?=
X-Exchange-RoutingPolicyChecked: D3R1jXas11xpqwIGQVbO5492LyiBXF2XfrW0jvQpyb39QDDIKJftjSDGZBSlSeOCzj00ckAucZaIJcfuC6ui9i09kKQV54QS6VdqB1wpV8PdkxbRqi3UBplAYbkbKj91USKPG1oroMGnEjkB0TlY2Ynhj8/LLngDp9j4lIErgPXW09KHt8nxap8/iv5Z4fc9xi8u80E0GQGBmsGPozjM12xkXqbr+gmGonSE7NQ6lKEdb/hfo5jWgwGN9Nd+YQepbmy/pYFU/ns/g2a0yYPZ1H2mr+UI7QNwXr+84oEbKtMGSBZ1rMO0HmFVR2tUDOmgSt3WE8lp5/BQ5d+DnraZ6Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 65171735-e358-4f82-7701-08df563c4811
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:35:01.9426 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0+hyhzmcFcPf335AMK9xx+Le1d0ciHUAmDlAOFhvOsiOjXrfX6POzUicWoWq/vCiHH9OTzg/5CCm+5NEQ1+b5xwIOrNoKryZS/AbSzNwDrg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 2:18 AM, Petr Oros wrote:
> Hi Przemek, Tony,
> 
> this series is marked Awaiting Upstream in the netdev patchwork and so
> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> [1], so neither is in the netdev queue any more.
> 
> Arkadiusz reviewed v1 of this one and Alexander tested it on
> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> reviewed all four patches of [1].
> 
> Could one of you ack them so they can go to net directly? If you are
> fine with a series, please add a "pw-bot: under-review" line to the
> ack in its thread, I cannot move the series back myself.

Series LGTM. Not sure that I can change it but I'll give it a shot.

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

Thanks,
Tony

pw-bot: under-review

> Thanks,
> Petr
> 
> [1] https://lore.kernel.org/all/20261202071642.2527605-1-poros@redhat.com/

