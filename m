Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5E1606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 07:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HwabYu9f;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grWmgBbg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4564760860;
	Wed,  9 Dec 2026 07:50:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AkQLF3k7I6oD; Wed,  9 Dec 2026 07:50:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72140608A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796802649;
	b=b7vU8VCWKJdjy+RqxQU5BZi10VV33tfrUYkcJDpwkorwaqZ4EEW/xPEs1yS2m836Xkg2
	 DogFzRHjQFj2kUvA+vZgRRfBDYzyHdrK1Plv8qZB19/GwYrdoKnkLMeXihmHkKyK5hoVU
	 FCkP+HURMonYAXK1IMVeBXleeDiSJfyqvxXiEf8gxRSKvASimHHe8KcxtfHV0n82TtGh3
	 79FQQZGyiTBl66iz1KDVfQphkC37HOmLJxW9yHZRZ+ApAH1dHbQPLLgq+LOwu+6kICHPu
	 p3VPwUUrkx5vaPiaWpMZqR8ptsyuqTbOauB0IwiePhy20Lv+B2q7B9KkeyynLQDwanA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796802649;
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
	bh=xDnoYAf09c1fTgQGi8rM4XjHFkOXrdGu0U+esick78U=;
	b=WOHifQmIoPLZeDUEVp6XT/6NUR8qyaZyE5XSOeqRAaQ+PV3Mnm8bwLlH2UGeDiZUrfe7
	 xk4i2yMHp582ivltYoDR1N9jnqkQosNnuHNOw+JM9I5pc6ePNTzAr9f8bz+zkqdIvvd/H
	 TgqXJ/sDa0Xg2f9vF+41FhZ7kv3XXN9RqE5W59uvT7fsRCqoRqc7RdgU7oZTSbOlk/c0Z
	 pD7ee6JT3gzct+kaCdzsqGt7qp3ou5GMNdaHj4dPvKypOgSneUYvuUVxYQ+NjKJa1bFdT
	 Ubulx04yIShvqDtbp7SUKNbCpM28p+tCz7loGVjhYAPyYYZzpuWkE9UrQ1dHREa+QJg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796802649;
	bh=xDnoYAf09c1fTgQGi8rM4XjHFkOXrdGu0U+esick78U=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HwabYu9fr8TNZEbuTjkiDuaLGkWlB1v5jwHdoT5qJr8QweFVz8pHztcZQqVFf42d0
	 8iuqX5MXedP2ag9tNlvzrbuL0SxsHK+8tLC/WIKY0NwXxaoZVoLRiaXmdbQXeUvUTK
	 1YTEbP292Uuo8fsK4g6mJLVqvyvSL5SlVv19FzDPQT040cI2lwZwOVSl0YVb5wXvlL
	 lGfJz4WDw5Dr8Mgwq3cH5fbVZ7nNT0A26skBjrm/9ANag9c4fIwnXhGfgXTP/h2E0y
	 mSQS+/5J9/Sc4Cu5TIGcf1SP/67addI6OehV+f2+6GAwUQ2/Ra42GOkWF4wFHKc9qn
	 alm09K4kr17Xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72140608A3;
	Wed,  9 Dec 2026 07:50:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 208719E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 07:50:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 11F9640105
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 07:50:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jAzUTFGv816e for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 07:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B8A8D40076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.10;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=grWmgBbg
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B8A8D40076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 07:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796802647; x=1828338647;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xDnoYAf09c1fTgQGi8rM4XjHFkOXrdGu0U+esick78U=;
 b=grWmgBbgwgoHhrhdHLphjpYxmqzTBNNglcN9GtPc3bEYnYGWB/SMKx0M
 q8FRaGu5mpiGwfAtFhcpEezzbsL51qafcgyyLlAtVk4sTVh1JEd6zrZpY
 qrgKKNS619oGfWgjsNHZMnvCcNW5D1N5Z/cfJvSMpwApfgy7GsRqelRNA
 xZ4fAiAS8okPeEUFj87JzNA9tLqm7QwVtRucywRdPQjp4mKiHebWUolWd
 fGCZupwwBQS7xxju03LcA2EJtrdVKynAc30msdDev6gzx8qAONhqfUPUC
 ErxR9wMR9bJRKiOkEy1plQVj5FRpeOARVuB2XpeWHOw4TbFZBLcFMRLei Q==;
X-CSE-ConnectionGUID: XIsat+GXRQOiM+un/U/LoQ==
X-CSE-MsgGUID: VZX4aI0DSeevyRiJ5ZaQ4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5652048"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5652048"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:50:44 -0800
X-CSE-ConnectionGUID: eQq9Kx2bSOWou+6Sx83bSg==
X-CSE-MsgGUID: G4WaA88FSyqzdgneNiq1Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17160524"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:50:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:50:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:50:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:50:42 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by LY0PR11MB972267.namprd11.prod.outlook.com (2603:10b6:404:225::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:50:39 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Wed, 9 Dec 2026
 07:50:39 +0000
Message-ID: <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
Date: Wed, 9 Dec 2026 09:50:32 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
To: ChunAn Wu <an.wu@canonical.com>, <pmenzel@molgen.mpg.de>,
 <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261209011831.445883-1-an.wu@canonical.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261209011831.445883-1-an.wu@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|LY0PR11MB972267:EE_
X-MS-Office365-Filtering-Correlation-Id: 5526ab60-b03d-46ff-4e71-08df55c91dd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261009223027099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info: oiukXktVQvOm79znou3S1PE58AJ+spuMqiBuu/0mLWECXVt8p5rbyzGZxwWO6g8OuJVrH8sjJfzgn5dD+CcRnnmyNMDRIJXQnGr8+XK+dpRXgTZPc0ZGVyTUG9cR1y9l8RBvtgJtIwahifufwkPKKPsbni+LWci6OJoa+VAN+X0MNHOuuj+dcmSFoeSe8FAoozOcIRxRACGNhRRn/pQFC2wBKDzd3kx6i2QEZa5GNwQzP98sSirkQV5V0LPlnF3K59N43+iNE9pkySCabZorqkFiAVH5fO0SACbsF6jPMsVqp5QJZjOW9Mx8VyhvYueg7tiOvddF/dhzeNXLgHKy+QIrSMmSv5u3vPMGapkcDH2ZBEf80NNSFL4Am4Tj28jGT2aaBsjJnnciAHSxkpaDAYrt75FwkvJxzxQO3HARt+dp8x9odhoaIrUYIltkAlvn0LVyhnRGK2VsKLgsrkW4QkPmKPEYP+NlR0Nw4nU6KiuzrYVXTs8QrLHKWsRQ6xqkJUN4RjXVWI3y+gV93hulHK2l3c878bWa06N2kevudD0bWLNTCXwEOKWvPoY5/+47ycB1V6kwD3S+G/SKyOyPhy6k6AHMdL+RS5oQIqyp00j1KJgkm50qqZYSqkn7EeV5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(261021123027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejFBWThlSFpiWklLckdTbFN2aWNmbzV1bE5vc3JFdkw5YWM4SDlUUUtVaXZT?=
 =?utf-8?B?cGU1NTU0K2hOckRqV0RpUy84TEdidksveStiUlN6VXdQR1dMM2hTU3J4djlh?=
 =?utf-8?B?REJGRXlJV0ZJQ3lZcGt6YjBweFR5YWtvS01IM1ArSFlRRnpxNEtDaURHcDhl?=
 =?utf-8?B?dWlLVjAzODBzL0NSSUdWa0ZnOVJuUENYNHROaHYzcFlSWmJNcHd0MWl5RDZt?=
 =?utf-8?B?L1diY0F4eDBRR0xVTjVQS0hlNHZhNk85eUhzM2hJa0RraUo4SzFtL2hMYjU5?=
 =?utf-8?B?QlhsUS9kSVFHTmRtZGNjVURUUStZMFdoTE15ZnorWC9ZbGZ1SmpmSUpaVFN4?=
 =?utf-8?B?cWZkR2ppSk1pVy9NeExCZ0JQZVJ3aWYzYW9RaWFuaGV0ejNiSG8zcGxJbkNS?=
 =?utf-8?B?QUpETC9LTUxOVVFYRG1nNG1aVGhQVjJUdjFaYnZ0NVRkdVlMdG9LWmhIRnlX?=
 =?utf-8?B?RXpqK1lpc3U2b1liMGFsMldja1VHZlBRS2cvMkcvb3hsdGUzb08yNU8ydHY2?=
 =?utf-8?B?dzh4VUUySDFIR1dkdTFnTVRSZ3hrdHNHTEc2V2NOdzJJSll5WHN5MUpXa1VY?=
 =?utf-8?B?a2lYYXRESkRmNGhkYjhFSXc2UUp6aldkd1lpOCtpeURQT0wvUVFjenB5emNI?=
 =?utf-8?B?MUowWDQ3elN2ZHM3Q2dkQ0NuMlRBdWIrcFdQUXZvMzNLWjROK01qc3c4RW85?=
 =?utf-8?B?SzRrYjVraDhGeHBGelB5alFCVTVkWUFkQnp2Nm42cDJGTURlQ3J3TjhOSE1m?=
 =?utf-8?B?Vlk3ZDAyR05Ea2RZVXJ4V0NsaGgycU5EMGt6ZlZ5bk10UStlMGM0cnhBY1BO?=
 =?utf-8?B?R3R4WXM3SWJHNDA4L0wzUXRkbTVvd1M2VklSTkJoU1JWNEpPOGkyMWQrMHpJ?=
 =?utf-8?B?cWp3MCtWR05vdE5EMEVKZmloSTFwcGdUNjRDU0VuK24vVDIwWlhjY1oyRkVB?=
 =?utf-8?B?NWdLYUpXRE8yUG05MTNOOEg1RUxpL3pJRG9GUVpxcmozRVRIS0ZheCthYndz?=
 =?utf-8?B?Z1VKRWlXaTNHWTUrV0hUNWlTKzJQTURBTVg1OHlCMjJqbXVkK2FIV04xWEJu?=
 =?utf-8?B?aFJOczQ0U2tPY0gvR0FhSk1VZ0doYUkrOWpFRHB5dnl6ZkRZdEl5dTVXdTZp?=
 =?utf-8?B?bytZeGt0bTNNSWpUd2d4U08yYU1KZmlCQk1MRitrcDRnOTlRc2RSVWxSWFFG?=
 =?utf-8?B?aGJhVW9kbTl1K1JVY1pId1lGclNZZ0Rnd0tWbktvV04xKzRwQldPUWY5L0Rq?=
 =?utf-8?B?UWR3OFFtTy9GcnlrTVhZS3FLOEVCemlKS243T2syVE0yKzQxcE1WeTRRUTgr?=
 =?utf-8?B?YkVQU3laeGdzQ3llZ3Q0blN3RXJ1N3JzN3UvR0VEbGw5Wk1TOVZDSXBIOUJX?=
 =?utf-8?B?VXZzanBRcFpZS2h3VGk0eEkxTU5STnEreTh4L05MeUE5TkVHcXVla2xlNjEr?=
 =?utf-8?B?cll6Ly9EOHFyK2xNSGVsVmUvVlcrSDNCNUtwU2FlV3pqU1FnUWhCMFMwT21L?=
 =?utf-8?B?Sll0RWtCUWZJOVV0Tkw0SnNBMWVKMGw4LzlBNks1SUFnVWVmRVFEUDRNZXM1?=
 =?utf-8?B?enB3Nm5Lako0dzZiSmhQM0phWE5XQnZla0FuZWpIeE1RU2FBM01hMXc1aWxI?=
 =?utf-8?B?cDQrVmR6aHVvb0JNKzl4UzA0b0ExN1M5MXcwand2NVFqeXdBaTEyL20zSlhV?=
 =?utf-8?B?RjExWGlNWExnUXF6YThHRFpsbERrSzR4c2hLdE55elN2cnRETDljY0xoRHhC?=
 =?utf-8?B?cjBNQnpPN0ZJMTc3TjV2SDdxRWhDZEFYVHpNdkVOakowUE5LZXFmRUQ3QkdJ?=
 =?utf-8?B?VmtTNysyVkZXMWdoQi9LRVpvUmwyRmRFYjM3SitLazh5TTMzNTdmWGJValR2?=
 =?utf-8?B?VE0vYU1pUHZPSHJvbWRlYnpKeUQ2SHNBZHVVdlVzeHVRSkFaenZDRXgzZ2Fk?=
 =?utf-8?B?WlFXWGliS0pLUFNjWXBkSGNTUnNRTVpNNHVWQ3NsZVRCRnBsMWNnOFJLZHA1?=
 =?utf-8?B?Um5NcnJHT08yUWVUUm1MRVhXQndmUVFwTFNSLytFcmpHMVRSOE1mbXpHSjRL?=
 =?utf-8?B?R01oRXNPbE1pbmIvYVBuTnorUE12Y3VFcHEvaVVtWVdGYXc0U0RNa1A2R29P?=
 =?utf-8?B?dTc4eWs4KzJEaXRLQ1MxYm5kTVdNcnY5cHUrcEZVS1lDYXBpT0w3b3ZDRW9C?=
 =?utf-8?B?dy9sanBDRE44NW1jaHAwYWhNb1RUckdwbThldi9zajJueUN4TkpabGlwN0Y3?=
 =?utf-8?B?MkdiU0tlNWpBb250MS9zbXdtYlppYlZoMFovdTFWRVp2Szd4cG4rdTgyaCtX?=
 =?utf-8?B?OVhvQmk3QXhieEdqT3llNERsZlIySlZzbWI5QUlFc1JMcGd1Qng3eE56ejZS?=
 =?utf-8?Q?lkua7+7h5lMERXKk=3D?=
X-Exchange-RoutingPolicyChecked: FwTk46w2kA1Yegg//OLr9O8QgRBi+bcf7/EA/GDN7NjdQ9rXGD/S8Ags+htMdUQI+M3i+PdPzh8cA28GsE6qLT1Xa3hggf5h6qz4y8RhG/vEZCFbxbzT4eTMRJzrSeyTnX3jtEIWSjC9S5MSxRJMKqYjG+FfbxcrkXJyt5puJ+d6Bo7M3wwIMZ/czliKOUI+xlJa0lzgJ2LF/EXDKpsfVu0UJGrFT8owaFbahr8yQmdffjs8zSk8Znh55I8swpvGjRsjy2hBPB9P6nPfQPEZU6bXo/3+EQ/b7+iB5p7u3U+uoZBpT0IFV6+c8Z1cBDCBXVCTOg0VeL1W338OWoAGjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5526ab60-b03d-46ff-4e71-08df55c91dd8
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:50:39.0553 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dluKeL0gIHZjbsWjIbQ32LbkWWnppIFZtn66852UadboZnBcdn6BwUNtOD6pvpEF8GDb0SzKMD5+ybKstWXr/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB972267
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

On 09/12/2026 3:18, ChunAn Wu wrote:
> On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
> 0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
> an IPv4 address by DHCP when the cable is plugged in after the system
> has booted. With the cable connected before boot, the port works. The
> vendor reports this on every attempt.

Nova Lake issue was traced to wrong settings and should be taken care of 
through this 2-patch series (without needing to disable K1 completely):
https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=535519

Could you verify whether the patch series resolves the issue on your system?

Thanks!
--Dima
