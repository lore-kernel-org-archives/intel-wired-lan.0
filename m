Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEE4606A332
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 01:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Wo8mdsJH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AV8bOVyR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E83060B7C;
	Fri, 18 Dec 2026 01:09:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G_mwuOP1O45n; Fri, 18 Dec 2026 01:09:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 856B060B97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797556197;
	b=r8E7DPX6s7NXXq0XPMosUITIq9+2heI71tEkTpFFMntm9WM9+XVTRiAkNkriwm80XnP1
	 uL5losSrIsZQacEpZwf72YgP1KSaz8657pnLGFzpFQkklrn44XGlawbu1tGDBlfnX6HnR
	 QfTQJHoEZrGBj90OGX+ncS6ZQs3Ug3sDXnCsAvSQkozZKE7oNFGnF5ibCiT/ZEiE01F8V
	 C1CLrviFMYrvgxXw3x+5gPMMXi3MIIfPq8QdvOKTBYbilJpDzj0QxhsvicDP32m0phKFi
	 g9UbkkETrnXW8IARrWxV/pVKarI+bAspPpyvP0JdJmMxgG/WHV5/C9ItPN8ulbThdAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=/khZ11sNyqCIPJ4/KWcycT7XIJxVg1HEXdm3yeaG+EA=;
	b=M6le0fo+0xcOYNMH7d1HYPDs0qfjqw6McLfemR75ARcEMZRNUbcBMUlcGQdTeOx3UuPL
	 syJOHszcSOpKk286eCJH9VPR+hAxWcVqH3L9Sh7C3Q5/zWwcBH4HIPMar3xNv/pVHQra2
	 5K0wl6z7ENm5eu4JONZBpVNj/nJQr8HfliwKDC8EM8xJpDwE33apT8ja85mYXEmNe8Twz
	 GrxWclr0WQMh/hQdAj7q8SOdcMuKDzrqxCBRoCxemRKuosdUxL7a+ihOM8IwsChBv4jVi
	 tlFvDsXBdHR3Z5cno2T2JSKn4o2/OfhFLCn5Hm9tPFL5X25sqAbOh5KJ2uoZIIwIWTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797556197;
	bh=/khZ11sNyqCIPJ4/KWcycT7XIJxVg1HEXdm3yeaG+EA=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wo8mdsJHEfNuxM2RtkLTpgK8frBuqHoNHsu4V8ldAlzph1X53ZgyClB1u8NWZ2hfI
	 FSTRHkvO9eJq/nCKvnclkGuwnF0wMkJVnGHZceFsHbKTVHPoZ9TnHskakLacR6w5Gp
	 fmTZ60j48G2f0/UnzBxxtMYLo96YVYmZRO2deJlhmSgTWOHwFt6DRA8W/FUUFb21Wp
	 1dnx/cYI4fLgNza/RqWoon1nscyuKkZXmvV/WOquAN2b13zJe0q4928cn2hUceXpX3
	 BGYJHG7hxsMLQxW3hT5oUd15ejzaJxkZYMV2x6DQhHG40TqdUdNo5P/Nz/Fygw8tF7
	 jB6sIA3mIr3cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 856B060B97;
	Fri, 18 Dec 2026 01:09:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D9050111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 01:09:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BACFE82257
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 01:09:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BaOew9_h4HtT for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 01:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB66E82245
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.10;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=AV8bOVyR
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB66E82245
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 01:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797556195; x=1829092195;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=/khZ11sNyqCIPJ4/KWcycT7XIJxVg1HEXdm3yeaG+EA=;
 b=AV8bOVyRRzBZr/4Vn0xRDaYvbhNcqZ4KHFNsOxYlvlF4aSG8ntC/VCYR
 0mQVirobiboTY08HhodD5N37gTPF2zxjFbTxXjsKeb2osDKGoquXHQpZg
 8pPFXpVjHbPQvU1FoTObmZSD8somQQyNdz2mV2fLZ1NffK5TF4DSMsV6x
 eRlOLtksBcu4+WdarpftXC0ZUcBIRUqWZoiLKVIbI02Bc7i10x9lSF6kA
 euw1+cEavh4hg3qNxDdN4fLqFR92rlWtGge2iTaQABnccdy6MkCQC6NOt
 tOe+Pv9Y3hIvXAibWJa1KUcD7WnwfmCelJYAICabKN3fexL58KZk6Ldb/ g==;
X-CSE-ConnectionGUID: wp5CczcETSutnK6KyMchLA==
X-CSE-MsgGUID: bsP8R6X4S9Wwika2xqGVew==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6587425"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6587425"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 17:09:53 -0800
X-CSE-ConnectionGUID: jeKvrUoDT1GH/Tp/Y/UuYA==
X-CSE-MsgGUID: fmOkuK5GRMStChH0Blueqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18601586"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 17:09:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:09:52 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 17:09:52 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:09:51 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by LVUPR11MB9835.namprd11.prod.outlook.com (2603:10b6:408:39d::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 01:09:42 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 01:09:42 +0000
Message-ID: <b13d29f5-e7e6-4b00-b8de-3f541ea710e9@intel.com>
Date: Thu, 17 Dec 2026 17:09:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 8/8] ice: convert ice_ptp_periodic_work to
 .do_aux_work
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-8-b2071436060a@intel.com>
 <sashiko-outbox-276283@kernel.org>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-276283@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0360.namprd03.prod.outlook.com
 (2603:10b6:303:dc::35) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|LVUPR11MB9835:EE_
X-MS-Office365-Filtering-Correlation-Id: 570944f4-a935-4c56-b8b2-08df5ca398e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: OTT/fGTqBq5oR9RRnkP8XPWCWT4+oi7poT9qU8IxoXvEt0TYCqcpvljsZDaNVCqK+kaggOBogn0K3hAPu9bbd+3A+NRC6MCchejA+A/epKfUFcC1pv+Vh6fowiyfJQkUvz+o/3wicJdNGrnPxAfIT3yocdZC2Srd2L0vofpWFZogWgD2OV0r1u2iV9jhQikgbtwwqrIBpcQIeEzkScf+wlPrpcoxvXK2Ti2h3c7w2NMuIjLFWpS7kJ1+vgQA2QqhEWvPtmatKpQb4D541XBYp1cmRZW3jfSyRsGYa2gjePoYbCsMxuSEAyVoCjoaJU4zBjO4hvIhQpsyDC9VggZjE++zNph96kda9TY+qhFgQcwstcqUVPMdLj6KsAp749NpypSIzVYPEWKxRM3yfxDIx6e4K0FDNV99Anr4V+KUWwsx8KOv9N/safhLBfcgM5GXGsoNV7bmhCf2lW/NMVaJmgjHa2hsIfOJ/MoT/RJjYzZLo5W4Sn64JN8Fu/E/OsVmjwggJdVJaY7txGTvVPJ3s/1h0pEgxyRtJqzs+aZZyT7DutinYTd1ufBUJiZPEWJxWZrnZSv3HgC8aCFQrmwC2PYKp3wnJCT7fgj9e/VOX6SO5fkHQFtGis/W9jHKLMlgSU29zSFCcvr9jAKIBlpH8a+/Uj4x+G3PVUMvxf3oLl4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0t1amY0dmg3RXptYXBFRDcvcnl2SktkTy9TMnlLaEk3dTBDaTJBclROdDk1?=
 =?utf-8?B?eDQ3aW00dUtGN0ExMWR0aGhvTGRqRm1DVGlXaDBzZGlmZ2RLR0tjTDRpN0Vo?=
 =?utf-8?B?QzkyaGVtZHVqcHNLb3NRTHpETmlxMVNzNWJ1ZFRWd3hTZTJmYy9mVWVTUUNa?=
 =?utf-8?B?ZGw1VzhBdytDRGNEcVpXTlpWTUtzakRGZHVhRTk1SlVYc0RaZjIxRXNKZDFH?=
 =?utf-8?B?dW9QR2FVVGRnVnpjbmxSSlIrOElLSVBzUkVUU1Y5M1I2d1poT2RtRzU0ODFO?=
 =?utf-8?B?WDg1R0VBMDNOYjBETGNaSDJ3SGdlSlFtZitXQUhacXJqakpFZERxMFlXTmFT?=
 =?utf-8?B?WHNjZGtDVS9weFVXbHJGZlJ2NDMrTzBCRkpmVGdwdmJlTzNYTGRyWXJXcG5X?=
 =?utf-8?B?bnNmTFlXa0duL1Z3U1p5cnRXRk1nTmtocUV3ZWpoY1JKSWVoWWJoVk5EQXJI?=
 =?utf-8?B?VGlhaktMODNMZFNKVXAzZnZ2Q2xsb2dEeG9hQVd1akJveVFhUGpHWGUyVmRn?=
 =?utf-8?B?MkxQOENISzRRV3JiVFpmNUllcUZDbEQ3aXI2aTlod2FTMjA0NkhUNHRQNHVr?=
 =?utf-8?B?WENON3NldHEvTU9CKzl2RVVQcHV2RkxVMU9hTkwwYkZiRGlBMGxqL3RUZzFo?=
 =?utf-8?B?MFg2M2FKU2tYWG1sbkk5RUc2OURFL0hvdVYxbjNtbGhkSFZFSDAwcTJySUFr?=
 =?utf-8?B?V3lVVmJjQ2pQVUpnOUJheXlXNUdEWno5T0FBS29xV0paWHhTYkd4Y3ZHTzFF?=
 =?utf-8?B?MUMyY3h4bW1GR1JOSkxkd1AwSDFxdnJ6Sk53dWtDWXlWcmN1OSt0QjNkZFIx?=
 =?utf-8?B?SUZyZjVmeXRvd0JZMGxQdjdyeFBWYTA1TFJPaUgwMGJEQWhCVVlwMlptTXAv?=
 =?utf-8?B?cy9oenRRYlYvQUJQbUZGZ05wczBFOFd0SHhmNnhWWUxKT3QzS3M2bGxpYnov?=
 =?utf-8?B?Ri9COGJ1VU1Cb1VVb2hleFlETWdrUmIrRU1TRXE4YmdCcjBIMjFIQVltS0dG?=
 =?utf-8?B?M3lTL3NTQTZySDhWcFNEdzcvK0wwYmZJVEJzdFp2amdFZENEd2E3d1AvZExr?=
 =?utf-8?B?NEZPWVNlV1dKZE1ienNSYnR3aElCd0dhNVorTHZsSWxHQUJjUDQvU0pqclpI?=
 =?utf-8?B?V1lVd2FjbFdSbkVRdHNzYnBWZm80YXUrS3kzZG4ybzcyaDdjTUlMeHhXaTFq?=
 =?utf-8?B?bFVucCtMcHFVR3V1L3NPdW5OUXRCb3Z2ck5LZHVtb01KelRseHpMT3o3RFlG?=
 =?utf-8?B?VTUzZS9qVVJMc01GT3h4QjdHeGdJQnJxSC9SY1JDbWlJeWRUb0xYVEVnc2RD?=
 =?utf-8?B?N1BNZHF1elI5U0h6SlVBRGZmR3F5NmJ6RHcwOWI3VUEzOXNNUG0za1JjUnhG?=
 =?utf-8?B?bEdEYjJoYkVqOU1VOGwzb2UvMng5ckVxSjlIU0FxK0VsYkhSN21EQUQwUXJW?=
 =?utf-8?B?YzdHZEZxS2FrYmk0VE5GQlc4NklJT2FZREMyd1FuZ2FaQXBGbjhrTnJBMU84?=
 =?utf-8?B?aHY5NnZkRUxwU1ozQllaY1VqS0JEeWxGeXdJQ3duRGxPU0owcGFZSGgrdk5h?=
 =?utf-8?B?bkxLdE82OXVhOFhjUWgvS1g3QU1NaVhYeWZRQTNISzJEMDlQYjhBY3h2MU9J?=
 =?utf-8?B?L3VPMm1YQkZyb0pOeU5OeFRjeHpmVEZLSmRIWUduTjlDSTdDL1B4THB5OVpY?=
 =?utf-8?B?WmgwLzZXUS9CVFZUQTZNbHR2N0REN1hDcmRWS1pVRVZYNnh3WDg3WUNTQm9N?=
 =?utf-8?B?aGY1RllrdThxUXgwcWc4QXpubEcvYWtOVk1xczBxaERzUTk2NFdMWk1UR1Yw?=
 =?utf-8?B?NmhqeXJjUmNmY09NajErTVZqSUlzK0hLN0hsS1hsZ1JlM2NBZHBMQUF6ZWY4?=
 =?utf-8?B?Y01laFAzSjhzdUdvK3drVFcyc2RsdjRsVUlqNFEwcEljZ1N1VmJvUTRvQ3lK?=
 =?utf-8?B?TnVWdXQ3Ky9YMkJBL0NDUWJIMW9uUHI2aVZ5enQvN2E3MHR1VE5QWDdwZEVq?=
 =?utf-8?B?YVpVMEFTRjNXRXd6SXZRdWYxTDlYQzh5bnQ1ZHF1SmRIK205RS9sb3doM2Iw?=
 =?utf-8?B?SmNnWWZFZ1duNk9MZlJ6QVpnSERUNjVKUmlNWDZzb3ZwNkZiRjBSRzNwT1F3?=
 =?utf-8?B?TlJyNC9STitYYUluRDFZMm93V0dROW5rNGRrejJOTzRKV0lwaWwxTElHL01k?=
 =?utf-8?B?RHJxWWwzb0RwQnl3Rk1oZWJmZGZYNVVZVEt4YTRCMllYQllvRU1VdzNaNzdl?=
 =?utf-8?B?MjZZbnlmalBzdHZhU21FSFluQ3pVVXhwVU1nMnYyVmZVWDAzYWpWbnRmVHNn?=
 =?utf-8?B?MXNiQnFhWHZBSG1iUC92VlNEUEtrenNhRDRueGRONjJIczhpR0FqQT09?=
X-Exchange-RoutingPolicyChecked: GlcirF35MTsuyTLLuLgG6YVehtCuVOCIv6JA/U/NaIa5Q+g5jUxAZ1ER0wBrjrkW9Elv+j7nFJJ4o4aA4XT1HA5pvIeRH/kMmnFcop0emlXyzovcKmg4ajCbiu9lsNJULcJsmrSxGbSCt63fpAJGTCfqhqHH7j+mRBXDgPLII+lV4TCd3Yy08D9yp+2xm8Xo/n4lr6V9v/jbTTS0SZ9Xm2Fozl3J0369nkq5ZxJsWYtaRIZawD487FbmNyUU2AzopoyCAXNOGo/30GY3MjNHhYDU8IrZd233hHODx20XX73XpMvhXCxJJn5D0zi8RobR95SatbQ0yuCzqzUqHmx4Mg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 570944f4-a935-4c56-b8b2-08df5ca398e6
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:09:42.5458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K5YLfbKipbHnLN4l2kItEAlKWs5CZDwAlrZ8FtZJt6xBWUzvO9NM/3I2j+cp/U1i73SEkXlkS2vfjGlDlRB1yr7qf/T8jNnjSvIye4DxsX0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9835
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 1:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] ice: PTP aux worker stays active after ice_rebuild() failure
> - [Medium] ice: ptp->clock UAF/NULL deref racing reset/rebuild with
>   ice_ptp_release()
> - [Medium] ice: unconditional cached PHC check at NAPI poll entry in Rx
>   clean paths
> - [Medium] ice: redundant cached PHC check and duplicate latch read in
>   ice_xdp_rx_hw_ts()
> - [Low] ice: ice_ptp_init() skips mutex_destroy() on ice_ptp_init_port()
>   error
> --
> 
> commit 4f6452a267207b40c4340a9e6e1f4e175ba98e4e
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: convert ice_ptp_periodic_work to .do_aux_work
> 
> This commit converts ice_ptp_periodic_work() to use the PTP clock's
> .do_aux_work callback, removing the per-PF kthread worker.  It also
> removes ice_ptp_queue_work() and schedules the periodic worker directly
> at the end of ice_ptp_rebuild().
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
>> index 6def9f277774b..65ee9c449a3cf 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_main.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
>> @@ -7844,8 +7844,6 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>>  	/* Restore timestamp mode settings after VSI rebuild */
>>  	ice_ptp_restore_timestamp_mode(pf);
>>  
>> -	/* Start PTP periodic work after VSI is fully rebuilt */
>> -	ice_ptp_queue_work(pf);
>>  	return;
>>  
>>  err_vsi_rebuild:
> 
> [Severity: Medium]
> Does scheduling the PTP auxiliary worker inside ice_ptp_rebuild() leave it
> running if a later step in ice_rebuild() fails?
> 
> If ice_vsi_rebuild_by_type() fails after ice_ptp_rebuild() succeeds,
> ice_rebuild() jumps to err_vsi_rebuild and calls ice_shutdown_all_ctrlq()
> without cancelling the worker or leaving ICE_PTP_READY.  The worker then
> keeps firing every 500 ms against shut-down control queues until driver
> unload, logging repeated CGU read failures in ice_ptp_tspll_monitor() on
> E825C and issuing PHY reads in ice_ptp_maybe_trigger_tx_interrupt().
> 
> On a successful rebuild taking longer than 10 ms, ice_ptp_periodic_work()
> can also run and write PFINT_OICR before ice_ptp_restore_timestamp_mode()
> reconfigures the interrupt masks.  Scheduling the worker after
> ice_ptp_restore_timestamp_mode() (or cancelling it in err_vsi_rebuild)
> would avoid both.
> 



>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 36b3ea1f4fa13..2277237f09f7a 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> 
> [ ... ]
> 
>> @@ -2850,28 +2846,31 @@ static void ice_ptp_tspll_monitor(struct ice_pf *pf)
>> -	if (ice_pf_src_tmr_owned(pf)) {
>> -		mutex_lock(ice_hw_to_ptp_lock(hw));
>> -		ice_ptp_update_cached_phctime(pf);
>> -		mutex_unlock(ice_hw_to_ptp_lock(hw));
>> -	}
>> +	mutex_lock(ice_hw_to_ptp_lock(hw));
>> +	ice_ptp_update_cached_phctime(pf);
>> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
> 
> [Severity: Medium]
> On the cached PHC time lookup added earlier in commit "ice: store cached
> PHC time in ice_adapter", is it necessary for ice_clean_rx_irq() and
> ice_clean_rx_irq_zc() to call ice_is_ptp_cached_time_valid() at NAPI poll
> entry?
> 
> drivers/net/ethernet/intel/ice/ice_txrx.c:ice_clean_rx_irq() {
> 	...
> 	hwts = rx_ring->ptp_rx &&
> 		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
> 	...
> }
> 
> ice_napi_poll() runs the Rx clean path on every poll, including Tx-only
> completion interrupts on shared q_vectors, empty polls, and AF_XDP
> zero-copy polls.  When Rx timestamping is enabled, each poll pays for a
> read_seqcount_latch() loop on adapter->phc and ktime_get_coarse_boottime()
> even though hwts is only used inside construct_skb (which in
> ice_clean_rx_irq_zc() is only hit on ICE_XDP_PASS).  Evaluating hwts
> lazily on first entry into construct_skb would avoid this overhead.
> 

This is an issue in a previous patch but it can hopefully be cleaned up
some.

> [Severity: Medium]
> Related to commit "ice: store cached PHC time in ice_adapter", does
> ice_xdp_rx_hw_ts() do a redundant cached PHC check and duplicate latch
> read on every XDP metadata timestamp request?
> 
> drivers/net/ethernet/intel/ice/ice_txrx_lib.c:ice_xdp_rx_hw_ts() {
> 	...
> 	if (!ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc))
> 		return -ENODATA;
> 
> 	*ts_ns = ice_ptp_get_rx_hwts(xdp_ext->desc,
> 				     &rx_ring->pkt_ctx);
> 	...
> }
> 
> Calling ice_is_ptp_cached_time_valid() before testing ICE_PTP_TS_VALID
> wastes a read_seqcount_latch() loop and ktime_get_coarse_boottime() call
> on unstamped descriptors.  For stamped descriptors, ice_ptp_get_rx_hwts()
> -> ice_ptp_extend_32b_ts() immediately runs a second read_seqcount_latch()
> loop on adapter->phc.  Checking ICE_PTP_TS_VALID first and validating
> staleness inside the single latch read in ice_ptp_extend_32b_ts() (as it
> already does when rx is false) would avoid both.
> 

Also an issue not in this patch, I'll try to clean this up in v8, but no
guarantee I'll have a perfect solution.

> [ ... ]
> 
>> @@ -3443,7 +3428,8 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
>>  	/* Disable timestamping for both Tx and Rx */
>>  	ice_ptp_disable_timestamp_mode(pf);
>>  
>> -	kthread_cancel_delayed_work_sync(&ptp->work);
>> +	if (ice_pf_src_tmr_owned(pf))
>> +		ptp_cancel_worker_sync(ptp->clock);
>>  
>>  	if (reset_type == ICE_RESET_PFR)
>>  		return;
> 
> [Severity: Medium]
> Can ptp_cancel_worker_sync(ptp->clock) here (and ptp_schedule_worker() in
> ice_ptp_rebuild()) race with ice_ptp_release() freeing pf->ptp.clock?
> 
> ice_devlink_reinit_down() and ice_remove() call ice_unload() ->
> ice_ptp_release() before ice_deinit_dev() stops ice_service_task, while
> ice_reset_subtask() runs without devl_lock:
> 
> CPU0 (devlink reload)             CPU1 (ice_service_task)
> ice_devlink_reinit_down()         ice_reset_subtask()
>   ice_unload()                      ice_prepare_for_reset()
>     ...                               ice_ptp_prepare_for_reset()
>                                         ptp->state = ICE_PTP_RESETTING
>     ice_ptp_release()                   ice_ptp_disable_timestamp_mode()
>       ptp_clock_unregister(clock)
>       pf->ptp.clock = NULL
>                                         ptp_cancel_worker_sync(ptp->clock)
>                                           <-- NULL deref / use-after-free
> 
> Both ptp_cancel_worker_sync() and ptp_schedule_worker() dereference ptp
> unconditionally.  Stopping ice_service_task before ice_unload() (or
> serializing ptp->clock teardown against reset/rebuild) would prevent this
> NULL pointer dereference or use-after-free.
> 

It does seem like we really should have stopped the service task before
we unload yes.

> [ ... ]
> 
>> @@ -3875,13 +3835,9 @@ void ice_ptp_init(struct ice_pf *pf)
>>  		}
>>  	}
>>  
>> -	err = ice_ptp_init_work(pf, ptp);
>> -	if (err)
>> -		goto err_exit;
>> -
>>  	err = ice_ptp_init_port(pf, &ptp->port);
>>  	if (err)
>> -		goto err_release_kworker;
>> +		goto err_exit;
>>  
>>  	err = ice_ptp_setup_pf(pf);
>>  	if (err)
> 
> [ ... ]
> 
>> @@ -3911,10 +3868,6 @@ void ice_ptp_init(struct ice_pf *pf)
>>  	ice_ptp_cleanup_pf(pf);
>>  err_release_tx_tracker:
>>  	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
>> -err_release_kworker:
>> -	kthread_cancel_delayed_work_sync(&ptp->work);
>> -	kthread_destroy_worker(ptp->kworker);
>> -	ptp->kworker = NULL;
>>  	mutex_destroy(&ptp->port.ps_lock);
>>  err_exit:
>>  	ice_ptp_clear_update_time(pf);
> 
> [Severity: Low]
> Does jumping to err_exit when ice_ptp_init_port() fails skip
> mutex_destroy(&ptp->port.ps_lock)?
> 
> ice_ptp_init_port() unconditionally calls mutex_init(&ptp_port->ps_lock)
> before allocating the Tx tracker, and err_exit sets ICE_PTP_UNINIT so
> ice_ptp_release() will not destroy it later.  Either adding a label above
> mutex_destroy() or destroying ps_lock on error inside ice_ptp_init_port()
> keeps the mutex lifecycle balanced under CONFIG_DEBUG_MUTEXES.
> 

This was a mistake in the ordering thinking that we didn't need to
mutex_destroy if init_port failed which is false. I'll fix it in v8.

