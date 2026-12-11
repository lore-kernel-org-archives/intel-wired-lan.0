Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64028606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 22:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cTh1zxaX;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fy2eHbp6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3ECC080FFB;
	Fri, 11 Dec 2026 22:02:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Va-5yYBo44jf; Fri, 11 Dec 2026 22:02:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8146980D77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797026553;
	b=fejn5h2hz6DFBWe2d8rBaWUPkjiAJVXP4Wc3GjVur76dg0rNecPtGYKk+N4yrplakOx4
	 2uC4+NbKrRA6XVA9pXP3GdfALwzL58cVH5342WITeTqchA0c/VLGt7/cMjTwsVXotRqWe
	 L1nuxisjrxAV9a59R8UnXpbC4GvCfuAePyVKYHmGNHmjFbqJI4evmpn2OK7yk1R7f1I5g
	 Kqlv1yQ44P/cqqryaQ1w5IOVJCixhxWtlU2HNT1yWcjWYN8SfphgWNcStvNDfbr+8C4k/
	 FPt9PGuN8b66339gBErSgRV/I+Ny6ghHAr6xXsQ7Eiu1I4fNcBYKIONy5p1ey0uJb5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026553;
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
	bh=cv4qTcIr51kNWpefa/CX4QVu7kZ/NKUgSiD62xGrnaQ=;
	b=EclmT3YxufUuGPztxkY27rY0GtjlbKUA/RefNmJQTHi31oPBnIHL/X17b/tsO72Zgp7V
	 kD4+w2XvgxYX+S7Uynw8BrR7zJzts4EnLlh+gn22UFBjLxT0uzC0awbXG+iihC9qAfioE
	 d/rCqAEfxZ9rfJzmRvdWl1fWWOGs61VifJbHiNt1XENrODZ0ma6Y5LoqbUNdoAwmlBUEN
	 IY14urikAnTbnjaId6MjKEMdpzXWAcQmvthRz+/N01L5zdawlqOCzj1z4CT7Gmgoab6Jc
	 D3g09gDjGH+mCuWpB6IJ3FFs7sadzuutpYyM5Ok+0BUsV3mR6YeH/aX7cqutTLhw7wQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797026553;
	bh=cv4qTcIr51kNWpefa/CX4QVu7kZ/NKUgSiD62xGrnaQ=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cTh1zxaXq+s45/36bb44qj2r9VyRI34rN4hU7XkOkVUM02kUscsrybAroM3Gt6F+X
	 Sc/nOK560saxifEMjqZeUnMxAdcG1bZQXOqV1LNVDAEVZ8B9KLF/vOaXLDSjEQNgsm
	 SdAEYKPZJa8Ot16oYjgF6RMmcL0BympyTI0SX3JN0PndaziS6NdyyI3F8j1qgXQw4l
	 wjsMXAhhXpZ/vi7gEwKU4ZYe2MqzNqYDhNKCCyvhGfZv6SbK5Qgf0V/QdkCO8CDz+v
	 SOLCbkzJWErHddo/yKCpz1icOnkEOZrq/VYtvx9a0HHudbEnTX77+OPvQcaXnYwUuv
	 +QuB69j8ioqXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8146980D77;
	Fri, 11 Dec 2026 22:02:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ACFBE364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:02:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E52D40C5C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZSgva58OVU-r for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 22:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C54C140C54
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=fy2eHbp6
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C54C140C54
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797026551; x=1828562551;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=cv4qTcIr51kNWpefa/CX4QVu7kZ/NKUgSiD62xGrnaQ=;
 b=fy2eHbp6Wk5YokyJhOOCGyfohBoFCBU+o5XFodYDQu0qa9uGv+0tL3QL
 gWOj6fOL8bRF2GtEP1od2XhhkYrdWuD//PPKW6N5zIeloHh9WDMGqkEQq
 w5pHqlRTEaHvsVebnsRTmy2WQO28d/TZQZ16DxnESoKFeQxhn5Q/YTrla
 fogRaDDZSVYmix8E5Seg9/PrQgr9Awhxu2QA6IsVDVsRXQfspwmDshvMH
 MzEbk0IQELMFO6jAPjpO/Ss5Id5mdm1wgk//1Ki17pNpMLrOykt8RuUJk
 scd78eztiS5PhNVj5MucmMrSfLNJQlupDlnc+a8YiLGb4JNI3VyLMY57+ A==;
X-CSE-ConnectionGUID: 1GGpvhhDRAqBhRXPccmcVA==
X-CSE-MsgGUID: vxW3iY/mTmWCMG1v1uAghA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6100652"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6100652"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:02:30 -0800
X-CSE-ConnectionGUID: cst9PMgqTVeQtWJlLH20Ng==
X-CSE-MsgGUID: d3bENiIjT5aiDugzd6WfZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15939342"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:02:29 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:02:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:02:29 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.22)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:02:28 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by IA4PR11MB9324.namprd11.prod.outlook.com (2603:10b6:208:569::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:01:00 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:00:58 +0000
Message-ID: <9bd34eca-e49a-4329-ad88-f2a640cd348f@intel.com>
Date: Fri, 11 Dec 2026 14:00:55 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: skip PHY port command preparation on E830
To: <sashiko-reviews@lists.linux.dev>, Milena Olech <milena.olech@intel.com>, 
 <intel-wired-lan@lists.osuosl.org>
References: <20261208150553.89449-1-milena.olech@intel.com>
 <sashiko-outbox-256913@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <sashiko-outbox-256913@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0142.namprd03.prod.outlook.com
 (2603:10b6:303:8c::27) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|IA4PR11MB9324:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e71cc14-a0f6-47e4-cfc6-08df57d23c77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|4143699003|11063799006|22082099003|10067099003|18002099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: IHSOJBzUGfvKfGektuJrUDG+EDKzLEyHOKj8FJOMLMydoVu9ngYFlkP8NJpcAcEXR5OdeS2nqs8copBU+9ieO6VWt+JzuinraV0da+rBNpKZZf4jvU1f3bcFP9eEQU+iT1st0RW4MQRO4z1mMY8YqzE86gDx6Qa1Qwm8nFbwzSt7h+ngmzrffMgtsIwqAOBIFTHW5z79YpWSInOPoj90+cP4AeHL93Y/T5i8PCdyJ42ry0RdFlNv/0P4iQJDVKRBU0tTAtr0seNezBMKJ4UcE6vNBCaihW1XjJfrEJNxgR72wRhtO57FJ5Gq2WBUl6IgA0OhiArOKWqKBnuNtaIdBQ7hICR0m83Gnk/2THYEIcXP/HVIrM0l+Fs0K9+uOrecnMWHaYYaJ6IhRvAKdppBp0lDP/TM5eL/wmbJqJqzk/7usbbzbsQinYDb14EIb2IqYFjNJbmOouQOULtz5tvzhFngiGnsaUvhS9SZzBRUBLnftOu9a/cMjuZ6PxHeF/kbCnJY+j8eYybdOvNZRHpjbZlbbbPbPq0P+9g8USWnP9cJzUeBkVlpeUHCr3VqI28Fpruqza1ezMcnS9QHOa9ZmBUJTeXv8sE+HXHc+OHAjuY7+DmEeNyekT26u76x+pUyoBsQABfE755sNqJapjLGd3jjSAH1Fto5AhgxdigmKOI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(11063799006)(22082099003)(10067099003)(18002099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wktpb3d2RkxvTlN2M3dvT2YxZkRsM0l6eDBFMXBKeG1aNDU0cHhIa0pGdjNF?=
 =?utf-8?B?WmcxVkI4aHlsVVV1WlRncExLMkVPY25yTDJTWHpVUHRNL2hablM2R3NYZ1Bl?=
 =?utf-8?B?eC9INmZ6OTVmWEo3ZE10bkd4SXhuQ1EwODZDaGVxL1RRZHg1YlNNTFdFSk43?=
 =?utf-8?B?TjZ6TkVPUmh1V1JNM1lobEwvZmtYMThmVmU4YUNqdEhsd2xRRm1aUERMQzJI?=
 =?utf-8?B?dTdjck1CaXhJM0hoUGZLT1JHeStrSDl2QWUvd2tOOUpVaDdnc3JIaDMzcGUx?=
 =?utf-8?B?OTlZZXBaaWFVN0JjZit0dGIyYVpjeTdKc3o2RVpLNVlHdGlkRTlyRWN4VjdJ?=
 =?utf-8?B?dmg1MUZHQ29zK2RVeWlQVEtINVp3RGVvTngwQm9zT1hKWEtSUm1wRmczbkhr?=
 =?utf-8?B?Yjc0QVpyb29Ra3VlYk83OG5HNDYyc3N4QURldDRLOG1oaENCWk9ZMmkxUGwy?=
 =?utf-8?B?SFVLNnNUVC84bEZDYWlWaUVVWlNpbjFFZmJ2Nml1TFpPYXk0Rnp2S3Arbi9n?=
 =?utf-8?B?ejBpa0JLb1d3NlJ2Wm5hQThyK3hVSThHUWVmMFVmSitVOGVWMlFueTRuN3NU?=
 =?utf-8?B?bjhVaFhMN051QWNieGNXbU4rSG9mUGJEeVFDeVZuY3REYUE5aS9Ta3d3b1hY?=
 =?utf-8?B?ODBhUC9NK2Rtc3NMVUpIbEowaGdkenYyeitVRkJGY1JBblE4Vm84Z3JQSUJk?=
 =?utf-8?B?akJnekVDUVpLRlFxQWdzd1h3dVV0bldrWUl5V0ZLeDAydVI5bHpMTlJvc0N2?=
 =?utf-8?B?UWNXZTlLZ2MraUVqYjRzak8zeXVFWDU5K1VXOHV3b3ZVckVrK0UzbUNzRmxX?=
 =?utf-8?B?Nm9sU2V1eE56MzBYMU5icTJEL0c3ODdLd2lIUjdJSVpIa1RxNkpybFNOaG5w?=
 =?utf-8?B?OUI2TGR2VU02QXpGWmQyM0d0STJpUFdMek9EOUllNVhXMG5NTDlkdW1TK3lR?=
 =?utf-8?B?RUlkSld4TEcxMVdwdCtBV05qb3BURzVnWmlwZFVNcDRVaDR0bnA1S1diMnli?=
 =?utf-8?B?bUNNVVZ0bkdRR3NnWll0eWxwelV1MjhLb2xaL2Jtd01hR1VPOWxKb0NrekJO?=
 =?utf-8?B?S3BsU1RCNGVWMk0rS3F4dG1Wakc4aVl3NEtMQThVa0h2b2JkRVRTak5URlVx?=
 =?utf-8?B?Yy9YdW5maGl3aGRtdzBqWkxsZ1J1azByYlV6d1Y1VVIzR0NnWVlqVzFZZXBZ?=
 =?utf-8?B?M1FEZ0E3YzNSenNtQjdFVVdxcUpUcnVudHRyanh5ME90SHN5MWlSQ3J1MFpR?=
 =?utf-8?B?eFMvUDJhazYrME90emM4aENwNDU0M0lQaGpzMXJWZ1pmYmR1T3pYWWx4OXJa?=
 =?utf-8?B?cTZhWVFNUmlndHU4KzNiZ1dCbFBudjJOb2tuYllIQXBvc0dYTWE5R2JyVXNx?=
 =?utf-8?B?L1VDS0c1bVlVYmc1ZE1jZ2ZWbFZ5emRodExaL1JGL0lWZnJ2NVBaRHhyRFor?=
 =?utf-8?B?NGl0YlB5MmU5ekcyR2RyZzBPd2pzaTVqcUJMRTJYT2lTRWpLY2M2QnBGaUJq?=
 =?utf-8?B?UnhlZnBLaWVRYm9yZjR0MkdpUDg4S0NtRXlhdWQ4Ym5Zelpkb3BrQ0YzbkZE?=
 =?utf-8?B?MFZNMFAwQURiRjdrUC9sb0pmL2o3K1JTU1grUnF0dVphNVczZzZiWi91VWZ6?=
 =?utf-8?B?N3lKRUkxTlk2SEdINFFaTE1ydmNhbzQwZHN4VGZvZy8wNHU0dS9JWDlTd0NI?=
 =?utf-8?B?NDM4V0xjMERrMFRqTEpUdVJsMHVYd2hESWYzaHkyK0duc2pIVGxwOHZFRTNN?=
 =?utf-8?B?UWdYQkhPbHkzc0drUzZ2TElWLzRDL3NuRG9YNTh2Y2Jvc2paQjBOQkxyS2Fw?=
 =?utf-8?B?b3A1eE43clkzZkwrdVhyeEVmV3ZQa0pnU1dQd0pDNUdBOGpPU05GMUlVMUk4?=
 =?utf-8?B?WEhMem9MMC8vVFd4L3BxRTJ1KzlIWCsxdnMrdmc5clllUGNlL3hTV3BLOHE5?=
 =?utf-8?B?QTN6dG1leXYvMDhCeHZ4eW0rUEloSnNObkRSOWkwZlllNkNKcUlaYmZ4bWpi?=
 =?utf-8?B?T3FWYTYyRG5qclJLWExydW1Zcm81dHlSRWw2SnRsa2lyQ1dxc255WEhqNzJT?=
 =?utf-8?B?RDhTMUdtRTJEUmxYY2VaRHY3bUJFNTE1VU55Qk9scm9rcGhrVG9YaENwOURC?=
 =?utf-8?B?RWx3dXNMMlFzT1cxMHJlS0FPd200Z2dkWUpoQlZOdDREWkZqeUFQa3Rtbmx2?=
 =?utf-8?B?Q25tcjlQOGhoYy9iaUJzcVovYlpSU1FndkozSG1aSjh1ZTRTdmloMUVCVzBU?=
 =?utf-8?B?TTh1cHMwbjJDOTlCbXhTYjNsMTQyNWRrdWNsRko4UEtnaE9yUzlIZUNVb2Vr?=
 =?utf-8?B?NkJYdjhlT3A2aXROQmVmUWhSS3pGUnZ0R2JmTHpia1VMaGZHTWEvcFNGY0Zh?=
 =?utf-8?Q?eNqqvSgSRlXVHaj8=3D?=
X-Exchange-RoutingPolicyChecked: dHQsIum/lJO/C3VXQQ+GYpt3Kv4n4dSAqBMECEo40z/fIFiS0XTcIn00wn1KqXfeh3fMKB01SADPKQpyyj39NdJYrnanH/E6hiGF9KEVxG9i3CO1t2veJuOEkPcyX9RpalRBH70zw3pQ1igW/wK0LKDZrVoc8nfQ2aAFK3dn21uSD/s9OuBmUMYXlKjZRZFPdVSsfSQX98XLiP/+5eRSUfAXnQYiDgz8ljtSUbCz7PPvlDq7r3iSydFxcPk91aWnzTvbex/xquftXtxPlvILVxYwL3qVTgIlJz6xaztrl//rDtqvtNoh5uZOigPmHtE4g8leRmw6Eb5EfdgZeRa3AQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e71cc14-a0f6-47e4-cfc6-08df57d23c77
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:00:58.5082 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yuhon8Ufu5bXTJpGvG+kDjl4y5vSMASqsjK1zHSjbztoutWWgCVpPKNy39LJNzW9C9tV5O2iPtCoWmcs3CFx3vITKFqnewRKMcHBCmsz+mE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9324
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
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/2026 7:35 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ice: dead E830_ETH_GLTSYN_CMD and case in
>    ice_ptp_tmr_cmd_to_port_reg()
> --
> 
> commit 6bd6c7c823869a8f88ab25cf1fd306f605cbe5cc
> Author: Milena Olech <milena.olech@intel.com>
> 
> ice: skip PHY port command preparation on E830
> 
> This commit makes ice_ptp_port_cmd() return 0 directly on E830 devices
> instead of writing E830_ETH_GLTSYN_CMD to the PHY, and removes the unused
> ice_ptp_port_cmd_e830() helper.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> index de389c354b75e..55ed7f36f839b 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> @@ -5262,23 +5262,6 @@ static void ice_ptp_write_direct_phc_time_e830(const struct ice_hw *hw,
>>   	wr32(hw, GLTSYN_TIME_H(tmr_idx), upper_32_bits(time));
>>   }
>>   
>> -/**
>> - * ice_ptp_port_cmd_e830 - Prepare all external PHYs for a timer command
>> - * @hw: pointer to HW struct
>> - * @cmd: Command to be sent to the port
>> - *
>> - * Prepare the external PHYs connected to this device for a timer sync
>> - * command.
>> - *
>> - * Return: 0 on success, negative error code when PHY write failed
>> - */
>> -static int ice_ptp_port_cmd_e830(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
>> -{
>> -	u32 val = ice_ptp_tmr_cmd_to_port_reg(hw, cmd);
>> -
>> -	return ice_write_phy_reg_e810(hw, E830_ETH_GLTSYN_CMD, val);
>> -}
> 
> [Severity: Low]
> Should E830_ETH_GLTSYN_CMD and the ICE_MAC_E830 case in
> ice_ptp_tmr_cmd_to_port_reg() also be removed?
> 
> With ice_ptp_port_cmd_e830() gone, E830_ETH_GLTSYN_CMD in
> drivers/net/ethernet/intel/ice/ice_ptp_hw.h has no remaining users, and
> the ICE_MAC_E830 case in ice_ptp_tmr_cmd_to_port_reg() is unreachable
> dead code.

I know this is a low, but I think it is worth removing so we don't get a 
patch later to remove these.

Thanks,
Tony

