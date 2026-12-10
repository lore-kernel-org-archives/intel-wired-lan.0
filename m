Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDB8606A335
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=67TXmIPe;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZtamnqn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF74481FC8;
	Thu, 10 Dec 2026 01:08:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z_tizi0yfMtx; Thu, 10 Dec 2026 01:08:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 269C181FBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796864914;
	b=tUIrBfNN/F8umoX4OVRww/bzfpn9piCL3vx9WhUXe+lWPuu9tb8IC9Da4tSz5LgLJP0p
	 Rmke30D6HyoTTZQpuK0GnAwvfWLfvE222+ZZpfavDJ08P7eDeAHjsFN+ooLICJQOmjz0L
	 wOhGak7MEHR9jTnTJBdrcYBNLX/FyZHeUYedfEzZnDqwyWgYzrTClYz9DOu8xlsx68O4I
	 qMxk+DEPD2G0fcQzC+z31TrcQ8YymFAqYL46Q02J+u92KKcaFbHEtvIFcb6GRTk8d6ro/
	 FuaK2OyymXzsM6VzXJ9sfdfMcm1i1bZcIiba1iGCc0gQvcbCFNU+WcqWFYeEzyhhoPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796864914;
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
	bh=P4l2ouStB7aUHjazgMai7y1xWNRwgkuweb+xuoZ2T8E=;
	b=q9uUp9xoPRgWERRyswEYIY4tBngV2yhwlyMLjeEAWpbYdt8dg8yIEKOJ9/F6jHQrrpGY
	 4X6Sr2HHV3jYoELX1WNTAkKYyWmvbbwcZ96jSgGrTASfOdJr5Ft8AyALyvxSvQ49Obxex
	 SwP7c5NXXZtO7dLHA1HAXR3pDqbI82Ya9Sfb+pRr7qeojg2vQ1GscAqBtYFB36aipEkey
	 hHZqxB+KI3vpbQAohGZbR4WLvYa1X9vJ8B4Vc6w1bmEnyJyfmMY1sPomj1GLHlIMA+yu1
	 hPpuRf36BCfgMmw5OxglgmPZ3SVxqo21p7WwP6WOq3VAuoCSsne1Pq5/KvRU0mnGYzQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796864914;
	bh=P4l2ouStB7aUHjazgMai7y1xWNRwgkuweb+xuoZ2T8E=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=67TXmIPenKyLZNVulDBP2Jx16VO//sMt6yCrZszM/nog2cOVdAtTLDG56SvpBM6jI
	 xW2INhzw/LFjX/iqs05WNW/xeXCk+uo0HLA222M7E1rjO+SrAKYrcPbab8NZbcsmzK
	 1B5Qu7xR5gbXJAlsctkaTzCYj+UxDh9rclS2P+VQrCqazpUBnxx1U+YrSPq2QMImdv
	 6Dt2O+P9/XRpTeW1z2X/hicaeWIHdrQaLLz33L/WkRK5G9MPnQaBHA5ZyU7/9YsEr/
	 4whGX+hEoo9NyAoZxfjNfvRMUCwJ+b/Ycu3gyJi+iHTFkdWMRjUGSTOVRbpiWKASMk
	 t6dQGvIwK+r8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 269C181FBD;
	Thu, 10 Dec 2026 01:08:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D7BAE25E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:08:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BDA1E40608
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:08:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWUwQlOJk2DL for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:08:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5E57040607
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=OZtamnqn
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E57040607
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796864912; x=1828400912;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=P4l2ouStB7aUHjazgMai7y1xWNRwgkuweb+xuoZ2T8E=;
 b=OZtamnqnSExsZLUAFT0zWhwcgSUaSyDrNSlaaFglvxzBJmnyrXUu29Si
 RlaBeUbd+e61UNsDpHDVGFMuYFnzxRFc+NE1I+KHhs+HaGRDQBQW8OgpI
 uvo+QLRdHOUshmOM7UermQ84uJ3M4R6fOBT8qhry4QLhomGucAEw9NTsu
 q9qAEoB57GDmpntmzRqQnsqDT918vRHQCHx4JNQYS7X8L+3qJQ1CbCFr/
 h5yHYBp2GU2xvXIalUMF8fjgZY2y0Z7uQDsNNNeZ0maqd2HSd0TfB7ToL
 eoU62mvvkXuhAVaD41sfxPfigR0se2eBaCOxaVsktuwG4neZPZR/1kUsY A==;
X-CSE-ConnectionGUID: EOyFhoJPTZGRQw+sNEwAGw==
X-CSE-MsgGUID: ZLB9GsfuReecr9bKrwwNRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5779249"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5779249"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:08:30 -0800
X-CSE-ConnectionGUID: DZ+KyRAgT1KvFHAsgCIuag==
X-CSE-MsgGUID: OfVtSSzWRfyLpIR3K18jrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15569504"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:08:30 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:08:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:08:29 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.33) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:08:28 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB5862.namprd11.prod.outlook.com (2603:10b6:510:134::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 01:08:18 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 01:08:18 +0000
Message-ID: <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
Date: Wed, 9 Dec 2026 17:08:14 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
To: Willem de Bruijn <willemb@google.com>, Petr Oros <poros@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
CC: <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Alexander Nowlin <alexander.nowlin@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>, "Ivan
 Vecera" <ivecera@redhat.com>
References: <20261202211046.3007751-1-poros@redhat.com>
 <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
 <willemb.7a267629888f@google.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <willemb.7a267629888f@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR02CA0008.namprd02.prod.outlook.com
 (2603:10b6:303:16d::27) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB5862:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c4b18b-4f22-4d94-8fc7-08df565a12e8
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|261022105027099003|261026140227099003|10067099003|56012099006|261028144727099003|261009223027099003|261026121527099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 9MxUpso461OsVOK1h8vfkPfXSDKDQQHzHo8hTIpaISB+tSSNrblDSzQD4pyti41G4tvAwbOxoFb9aw2mqnH8YqtNtcHCfXpsyEdRo+OfpOJTQZCMbDANllVhHV6xvZ8HNbQ+51DAx1iNu7WFodAvObJLpI1MibQEFK4/UPxRA+vCm4x76fI5gf8KTPoGoG1khYep3QLT6e+apkwZv4R0+MWFy6nMgUeA/qn/FYLCDijMmbjjo8vOvp2MH4spZreTmk0T98LasmHpF7uF37AsvkMdZwAcIg42IMQAk9bFNI8Jn8aYQX6wj6/SHf46Qug6fyDnAbWrvP34i/2R85/jpOEZkRDv+D0Z0ep8OFciFXxrdUr6L0LSOunLm1Rccf2lZkpx1wHEvjY5+dxSFMfATLJnTACLFRI0WSH8IWK9msvevAtfZbNxb6wIXix1+1CGH7pExWi97Tl+I7hxp82n1Qq5Pg+o+hr6lVHNkHosyY8XrkzIoHlrPpRis4/7ZRsGnoy/b+lcJv13ARQBZU0ydPblxehe/Ql+S60BEL19JkrHjrg4KnHp3Di6K/yz4Q1wPIl5EWGlZ0Uq1Jhs9w1NuKG/wRChYZVPMpW4MoD6cueGVrKt95VNYcvhZXwqLl/A
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3J0UHBNd1hQZi9QQjU2eGRTalJyR3VxR0FtNXlmZW9IcFNJVjZDSGJMdm04?=
 =?utf-8?B?MzNVYjRvcUNhS2ZpUDQxdE5neEFGRmI4SU5zcWlvZXV5VWVBTlgrOXJFeUE5?=
 =?utf-8?B?VHFHUFowZWZQck4xMnd2TDQ1MndacncyeGV5eFlnaUljck1mMFlvQms4bE5M?=
 =?utf-8?B?N2QybU5VZmVabjgxQ2pCVytJQ1ZRRWljZDYwZEV4V21uU2NpY1ZyT09PUW1x?=
 =?utf-8?B?RHRJY01zOWtHMXloVk91ZEhCQitvaEw5c0draDlHUGlvNUE0T3U3NjNrYzR4?=
 =?utf-8?B?ZHZNTWlWS09XV2FRdCsyNWVRWGJscjFIb0ExbDAyN3Y0SzhzWWFNaWRGcXpJ?=
 =?utf-8?B?c1JRN05kTnp1Yk9xaktsWStBL1RrVnh1TXBjWllTTU5nZ3hvQUVpQ2orRGsr?=
 =?utf-8?B?a0dWQ0xGcnhwaUVrbU1YMStaS3YxcEN0MjdPK05ZUEFwUDhIclo0R0ZxdEdl?=
 =?utf-8?B?dFV1WGR2ZWVwaUM0RlhzclByWExUQXB4bFVraUNwMWtydkhLUFQ2QzUzeHZH?=
 =?utf-8?B?S05KQ3ZqQWFZZ3VER1RrbURDTDlUeXRQZ0taRVp0eEppd3JpZzNpaEpsUDJn?=
 =?utf-8?B?c2h4OUxxQ3I1bzNmRGZnRi82eVNYTCs1VlpBNlpPSk5aTHdOTUIzZEppSGJN?=
 =?utf-8?B?dmRTTHNTZFdZWGFrY1dJTHp5bkNYRFVtNUorS0I1SGR0UEtZN1lBWENia2oy?=
 =?utf-8?B?dDN0MUFxZlVORExWM3RFS3c4U1BsSnRhQ1N5NVpPREp1VEwraVZNRDBBMFpk?=
 =?utf-8?B?VlJaRlQ4WkdmMm5LcEl6aGtVOTB1emZta0lBblZ1dXlpaXdaZTRqOFRmQTda?=
 =?utf-8?B?MXEwUzFVUUZwaTFnUE5oWE5zbDhycUdzaEFSanFmWUNhenV1amM2N290WEZ0?=
 =?utf-8?B?L0FrZUp3ZEpRMWRyTlNnRjUrV2JmdTlQcnNaS0tuQjk5QWpUVTJpK0pmZE5Y?=
 =?utf-8?B?SzFROFpEWFIyRE1QK0UwbGVMLzJBZExKalU3bDZqa2ZtbW9WMFNBdnNFam9Z?=
 =?utf-8?B?R3NQWlNWRXpjajlHcnBYenVLaVFOUmFQazhOQ3gra1dQK1MvT3gzNS9GaW9J?=
 =?utf-8?B?RDluNzN1WVdnMTByT3puWlM0akc2L05PUjhiMGI5MWJhTEIzb2YrUUpVUm9q?=
 =?utf-8?B?RGJZcUorL1FjK1dqZ1U3QUxHOUwyM29Pa2pXaVN2bTcrK09TbkFQanMrSHNi?=
 =?utf-8?B?cE1xQXIrWjBmZ200Z3IyRmpHbGlaenJiTm12VWMrMVZ6NFRKMHJpWCtrWWN1?=
 =?utf-8?B?YjlIZU5GU2RNMUJZMlMydDgrVlZXc211VWJtdDlNSFFpSlpJU05rMjdXY0Ev?=
 =?utf-8?B?MWVOd3hvRVpRc255NEtCczhwby9pNmUwUFZpYlhzNy9LeXVDT2dIbjZjWUdN?=
 =?utf-8?B?cjdKTHdpRHBMUld5YXNoek1uRXNCVVIrMGxhOVFFVHV0VENSMmh3bkMzTEdV?=
 =?utf-8?B?RjZ2NXc5bEhueG9LcmQ2WXNJaDJieU4yRlVrY0NMSEJpTlBlSytKbGRlc2hE?=
 =?utf-8?B?UFlTQ1o1YnBkUXEzM1pUc3A5bTVJOGsyU1JDQ3R0YzR1Z0ZQcnpsT1RvS1g4?=
 =?utf-8?B?aWdKcFZGRnBNc0diMkxlMHdOSitDb0ZHR2tlZDY0ZklGWG11RHQvWURzOHVC?=
 =?utf-8?B?ejlBYTMrNkFRRkVBNDRFUE5YTnJIZ01XRjNTK1BJSEw5d2xWeFB4Tyt3OEVn?=
 =?utf-8?B?THV5ZXdCZGhxME1PdnhEWkRqV0N3MU9XS21tWXZ2L295ajEyakdsbnlyaGxO?=
 =?utf-8?B?UjZJZHhyakNvaDFSb1hxS2hMNiszOFBUcFZYSzVpV1RqZkhuUVhrd2dFaXRP?=
 =?utf-8?B?S3piUzdEdE03U2xZcjhrRi95Z1ZSZUxDa1Q3bXZKWE45VUMxbHlmVDhoK0Fm?=
 =?utf-8?B?WE1TRE9UWklWRjkxcW5HRXRJOXorSXN2NnFxL2pYbEUxL2RoUW1WZTFHN2wz?=
 =?utf-8?B?WE9rWlZFd0FNZjNPWS8vdUZLRkNxT3BCSTlhbDF3dnJiUDhNbXpLMTR0K2I4?=
 =?utf-8?B?cGJNa2dLN09ObjNMcXpsMXh2Y20rTW04V2hmUTF0MDJGbDdyWTNrS1lOV2NK?=
 =?utf-8?B?Sm5vT2gzK2xiaEQ1UHU2ZnR5Q21oejBhUW82SzZpeDBnUU9OdjdsMVZiTHhj?=
 =?utf-8?B?a1l6OUlBa1B3SW81UGFUSVZSbzB4SUF5KzlmTHhXM21jRFpsK20vdWtVU3h4?=
 =?utf-8?B?b2tlQmwwWm1QNkdrTXphcHhxRUhzZVRQOXBRODcxZkp6YmtxNlQ0cm5KN011?=
 =?utf-8?B?ZTZ6Q0lvd1dEcjJ6OGdHd0ZmWGpVWlc4OEwwdFdTRFl1ZS9BdEJlK0g2YmJq?=
 =?utf-8?B?ZXdjQ2N5RHoxRHRERTJPT0xLdS9HdHlDbk5TM1lPWE5ZZWlPVDNzTzFmbmhD?=
 =?utf-8?Q?2h8GpmJyF9A1kBLA=3D?=
X-Exchange-RoutingPolicyChecked: EBhK3MzoSItZ9VVbo1yFyfFMWiG7lIBbygP4wZiKavPzA9oKr0jSqhFtQ7UKyzsoaPzgS/ykQ9Y6qx49ea+CdUaN3SNNacx/C/6EHXYA+pCuIcEDIcMgZmsOPikAE1s4HP+r/wbdDe1Ee2LKfkItAlHGy3xVElbjsfQyNdz/AnWb7CiHtffWwtI5MqDra8F7EsJKf4T3nWaXK+iqEPiUbhSrWdSVUvGqAYmu7XJBKMRyBYOk5gfsUiZ02n4nC8+UqR1PK58FbM1g2MMWrjGSNEzWqaTvwwWUjsrDjI5tunYSKp2NOc2+3hKza6RRkgM7915DA9AvE99d7QrEBUKrZw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c4b18b-4f22-4d94-8fc7-08df565a12e8
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 01:08:17.8142 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rSZsXnwVQhjS/iBdJ7bnsGtxVph+JDvIOsBDKKWpx0rfTAPn4ctLEBEtmofVPjYC8WnssNKscaKThb/N4Idr1NcE8eNCYftZFVjxlQXS0Ak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5862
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



On 12/9/2026 3:13 PM, Willem de Bruijn wrote:
> Tony Nguyen wrote:
>>
>>
>> On 12/9/2026 2:18 AM, Petr Oros wrote:
>>> Hi Przemek, Tony,
>>>
>>> this series is marked Awaiting Upstream in the netdev patchwork and so
>>> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
>>> [1], so neither is in the netdev queue any more.
>>>
>>> Arkadiusz reviewed v1 of this one and Alexander tested it on
>>> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
>>> reviewed all four patches of [1].
>>>
>>> Could one of you ack them so they can go to net directly? If you are
> 
> Why do these patches target net rather than the usual Intel process
> through Tony's tree?

There were some recent changes [1] that netdev would apply Intel patches 
directly with a review tag from an Intel maintainer or, coming soon, 
select reviewers.

Thanks,
Tony

[1] 
https://lore.kernel.org/netdev/20261125124652.3843638-1-poros@redhat.com/

>>> fine with a series, please add a "pw-bot: under-review" line to the
>>> ack in its thread, I cannot move the series back myself.
>>
>> Series LGTM. Not sure that I can change it but I'll give it a shot.
>>
>> Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
>>
>> Thanks,
>> Tony
>>
>> pw-bot: under-review

