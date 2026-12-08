Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E447D606A336
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 11:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3duAYDau;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MiYIBLDF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD00E40576;
	Tue,  8 Dec 2026 11:42:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fa8O3Sl1xkDu; Tue,  8 Dec 2026 11:42:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE4F5405B0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796730129;
	b=Fb+NEVM+yi12aW6oEhAlnPB0rkATRG5Fhc9B+B1sxPUO51hJhlGXKNwkTPKE4P+AGnVF
	 ZA1tUQEr7Rz1iiwK0E0qeN0vIzXLdH2we74WodnmeXsNf3iqgD+VhMdPqGi+gNm6glBi9
	 7KsrnxRQ7Vqqn43qCZiI7HeAkyvLIpKBml0zgsdHJfsJE7D52Rk2L7G6juF77T6qleEp9
	 iMfFjBM8e2zCAKdtsGZJ3ISP5aLxugV/KwjfGE2KbQkXscnHXBcILXGPVQDx5+v1nzcIk
	 lYm2+bYFHjPZuTzsyZFDgfSm+u8CMFjxoXN4lAYzFdUd9OGqm5kVUPLdV9BxQjlJB1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730129;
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
	bh=Y4LdsYrqamYknDL9nYwqMrKWfuEfLbQyBXDYopzvHUk=;
	b=TcUbomVmOrVAXvN5xiEUmUm1bZUwX7sHlr0vDB+xFHqZf0CAUh9NltT3VN7mDTc5rt+a
	 eUnm7EH3t95vfRSaPpLP4z5TQSmf//mnnwAjhTnrkiM9nmXSqMYmDq13HZHDWc3gIWJ1f
	 LEtFv95Mkvqm4aadMOtVREn6X9FMMoptVGS80GQUADjJySdNwXh9J/H014VfGJ8kXrisC
	 cpJI5zDKFRhKQNip5FJJ5sXvsQM0vTnxRwTkVKvK4fce4e1FnYu4NIu/0NcuKGfSib1ti
	 QRf4iraBxgYhcw78i7UPIN/wDlvtDdhwCSMxHCmzQaei9rOkAo3BTxCbsq/CJQmYJkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796730129;
	bh=Y4LdsYrqamYknDL9nYwqMrKWfuEfLbQyBXDYopzvHUk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3duAYDauqBq2+Gl/qr2YUbsY6/8MvFpmvELXzIJNhXjokdcsTmIlGSRPG5jBxpaa/
	 CeexkTfhPF1jhAKL1trccMV1XHGsJwd/g49miHuOuUFjv+QViOVGwP/VAAzSMGz+bE
	 bSAS7C12shdV8mSIvJhEDHhLVoy6ENbaORu8ex0v/ATVfIqTDtJohlfr3VdGAUTx9a
	 5y5kHcq3BqcAky6jBRITj9gFTLJMPAlGrQ/yWaqk0enhZWlbSQgUUn2w1zFOi50FFi
	 caQYU1LxyLMAe3V1T57YK1+jPxVROBadVwCGiUPrFHfITUHsVIW2t7wPJHyQCGWpTI
	 nhOOfjlv0c1Vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE4F5405B0;
	Tue,  8 Dec 2026 11:42:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 76B7195F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 11:42:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 685F9605E7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 11:42:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QxIpEsDJDQFy for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 11:42:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF4EC605E6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=MiYIBLDF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF4EC605E6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 11:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796730126; x=1828266126;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Y4LdsYrqamYknDL9nYwqMrKWfuEfLbQyBXDYopzvHUk=;
 b=MiYIBLDFCTpMPPqsIAJjckwiZiDZ8fXlybOvh0v6TFFGIG8/TdEvjpLk
 qmc14kNt1tLyUUcadhYk7XyMCWNN+BOODPbfu4W2mapZIFALR1cw0v6WK
 6wPpwq0fcKvksP8wL4G3h+dfXduBPhcBbVeD4IVuqhSwAdDXza0g7JZAU
 YXIjkFc2HJG4cDnSQv3fkMO9mCmFu0P+Zkknh6QxMuHV+zbuNNkzPfzrN
 OqWRIJfP7Ks5vlvja4XBhN02lh1YNyrIPboOASIR0VIPyxC6XOlqb9ls0
 zhsD9q7DGDjpEQE+K/ivt6PuBnWS35MYUQoeZnX8ufWfoQt94FdnND0CB A==;
X-CSE-ConnectionGUID: YgNOsByMTUK3sc0/cHISjA==
X-CSE-MsgGUID: 3YkzeIrDRKSFH/kUnCjXxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5675929"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5675929"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:42:03 -0800
X-CSE-ConnectionGUID: DxUhC+teS3el34Dl11AVfw==
X-CSE-MsgGUID: aadY3zoQRSiEer0AkYsIng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14754765"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:42:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:42:01 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:42:01 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.44) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:42:01 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by MW6PR11MB8309.namprd11.prod.outlook.com (2603:10b6:303:24c::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:41:52 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:41:52 +0000
Message-ID: <3013ea0e-1a7e-49f6-b24f-51433a50ed21@intel.com>
Date: Tue, 8 Dec 2026 12:41:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
To: Aaron Ma <aaron.ma@canonical.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 <netdev@vger.kernel.org>, Qi Zhang <qi.z.zhang@intel.com>, Beilei Xing
 <beilei.xing@intel.com>, Yahui Cao <yahui.cao@intel.com>,
 <intel-wired-lan@lists.osuosl.org>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261208080908.109246-1-aaron.ma@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0005.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::9) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|MW6PR11MB8309:EE_
X-MS-Office365-Filtering-Correlation-Id: 62747ab6-43bf-415e-36d3-08df552040bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|6133799003|22082099003|18002099003|3023799007|10067099003|261028144727099003|261021135927099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: dNMGeTE2J3wfv8H/BsnEixBR5q6P8n1uUd+8mJrM1FvDL1ENbFzTllBY0TqXXtG/Ow3y67s52OCuxMoOuz98Ym8ouXmYhnjukMoVoBj+rQPREVbL+fL2TybpqGFl9qGL5biCI6dXf97jtr695lL6ZTSsXH3q+2emRpwktw5XB5MnWx8Q1yK+M9tOkuk60VtizxzZG7bLFfsCo7nCIvm/fW3hWFusm6eJ3S4PrTaihHxpcUTYuPed9x8v771blqrsMwKy7ObUcP7ZJuQZfJ2K+5QeGcdzBZMpds4F08KphtCf6C0yTOeTEr6UDQysum/bOW+tx+eZPshHAfUbFF9JIN15pgywNIgA7tl16GelL7Fl+C85U4L/LNly00dSzabeiN0DB314HdZkkhPPTjZg4wNKSG/McYow2Wk+TmIDPVSD6Xy7tfYaf3J1v/mQCyvAqe86UApwoWI7LvfXuIYBjoD/D4G5pOPb9AmShe92Z6rN7uqe3v2mqAwFeLnI7AQ28Un60pgeQDWhQSxEbj2oMiZUXnJUCn3gAc/D4lBe84bxXnM4p942d7WuBEZUUKwqFoOwZZLgCnK2+ait9Q9PMo3aYiSQlthb6aex1189YlSSOylnfXs6uzEYL+koJVkdSYZkbKMTEog1wdbxcTDmvwphXFj0/Br9ZbbstAoAufk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV3PR11MB8508.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(261028144727099003)(261021135927099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Rlh4Wmx2N2p4WmFzeENGYmlFY3cwYThwamY4NXhMWGRpaytVV1BVZnVBa09Q?=
 =?utf-8?B?SHh1blNWWDFyUXdsOG5TNXJPQ1lFbWVrVDVMYk5wa2poeDhCc2tSVDFJdnBL?=
 =?utf-8?B?TkVoYVNNWjdwOW55NjhLSzFvQzNxcm04dDZwZG90cDBuaXVNZllubExVa2k1?=
 =?utf-8?B?c2huTlZIOG41cHBwaEdVOVNPTHFMVEJMOHRSQTY3aEtXTTJPYTlwdVdxRy9v?=
 =?utf-8?B?K1l1UFlXY0FoOENWN0lrSUlEclpXUC9nUUJsQUZFYzBndUQ0bWVHOWlQUGxx?=
 =?utf-8?B?MzJiS2tYS0NiM2VHbnB5aHI5bTA2VVFnbmVFKzFQWE9WcHNIYTl3bWN3Y0w2?=
 =?utf-8?B?ajlWM3VMTit1L2JhUnJhL2tHbVVlWmtQQno5dVA0Mkp5d0FNWWJQcHRNLytY?=
 =?utf-8?B?cFpSZHVoN2hobkVMWEwrelNPQXowdUM2WXlocytiUjQzR0M4azM0MFd4ZlIv?=
 =?utf-8?B?ckozOXlRS3kzaGhkNi9EOXRRUzVBZHhIVjdLcGN0azdEUzZLU2E0M3hUL1JV?=
 =?utf-8?B?T0pnSDB4c0JpOGdtWDhEQ2ZYMW5qb09GZTB5dlRoWWlwaitPU2l0eXlLeE5O?=
 =?utf-8?B?R2p4Sm1CS0cyYlN6a25BM2N2dmRsSHBSay9ZbWNPM1hiNm1UZHlyRXVTdmhv?=
 =?utf-8?B?QzJSUytRV1h1aElTMkN6cmExc21pOTZlSVhWbWo2MEFNTFJRU3p4clRmdHN5?=
 =?utf-8?B?MDR1cXBPSDlVYnlVMEdIY04vWjEzWUlsL21RRnRYSGJmNWZ2cDBUVGNycDBr?=
 =?utf-8?B?M3lOVGVodGxrWUdSUDJNVDZnV0lLcTBoTFNiKzllVGxRY1lEdS91bU00Wmd2?=
 =?utf-8?B?bGRIM0IrMDNRRnhqQjhRbVNkZGFmT0tGYXFBcDRDaU5vU1ZpN3piNngyU3Q2?=
 =?utf-8?B?Q3Fycko3Rlc1NXhEeUo2M01DZWROaVRMS1oyQ21EMEZBSkttQzNVeVFJUlRS?=
 =?utf-8?B?OXNTYmxtakp6K2tKODgrUHN6NmNXL3B5dmVNbGVxa2x1QXJLZXZKUlJ5cjVF?=
 =?utf-8?B?OUQ2T2NjNjlJSlJobFMxYjNiTlluZzFTbkdwZ21tQys5aXhtY2xNSlZLNHRJ?=
 =?utf-8?B?MkR5RGNTOFRiTzdkQTlQQ2t5OGpDYmVLUHBCU3BncEdDWFRkNjVyYTFBdTg1?=
 =?utf-8?B?VVpZbVVxVFFTMVdlRmthc1BKdENQaXJQanRuUlpSTTBCejArNjUzd01WVC9F?=
 =?utf-8?B?Y3ptWDZqT2VtOVRWYXNpNVRISk9maGFnQTZ5eVVaOGZEampZeVF3cmVlN0lu?=
 =?utf-8?B?MkxnS0VYVHZlMUovNlZYZERWREZuNXFlNFErMVdocjdTS01kaTJKdDJiZzBm?=
 =?utf-8?B?eG03STN6amFCTkQvc3lBYzEwdEx4TVp1RURjY0RNRHR2ZHViVzhxdjFLT1pn?=
 =?utf-8?B?ckJINVdESGJ3Um1STFJDUm9tY2lsVFVmKy82VUpLdHU1a2dqbUNrT2JyVCs3?=
 =?utf-8?B?SHZDMlJ0UmduRGVZZjhKYnFXdXEyYitCWmxWdU8zT2JhZTQvaWtsUFRSaGtv?=
 =?utf-8?B?VTFVREVBendOdmx4bUFzY0NzY25INnBNUXVIU3pqUTk1UFg0c2lZSFhGQXlz?=
 =?utf-8?B?QW9TeHRPQ3VWQU1lbHF3WG1qMUx4N09vRlhLS0ZTTE45ZHhuQmd2cU5URWds?=
 =?utf-8?B?MExab01SNXVxWTltSFluKzFnb01ybEV0NjNpMlF3T3M3VmhjUmtxMFdodDNJ?=
 =?utf-8?B?cHhzVjlZUHhxRHNBQTd4RmVuRFpRNHFnb0cvTHkxN25Tb2dTV1FVYnFGMjlZ?=
 =?utf-8?B?WFZOcmtwN2k0RE1MUm13cElrMkR5Yi85Z0pkNVpjMjlrajQ0N1pSdUpnSzNJ?=
 =?utf-8?B?M2REMDJoNHZzT0hNUnVNYWc2MnRMc1hGdVBaM2pQcEF1QTJZUlgxRXlnbjYz?=
 =?utf-8?B?QUFjekpWRi9MU2x0cGF1NzVVSWNXVkdWMWFOVHZndGliRGtOUDZKQWgxS0xF?=
 =?utf-8?B?VEI4dXJFbXh0bmhEcWM4WXFNd1lMek9IcVJXdXh4Sm5GMWRZZ3VLelExYVFj?=
 =?utf-8?B?TkwyT1Y0bHl2T21vdktDWjdvcWNIM3hOMWdVS2w0WFI0QVQ1dUd5UHc5bnFB?=
 =?utf-8?B?dGVRZVVRYXdYOFl6Z1EvMnZ0VWxZVUYwbnZIenFGWlQ2aGxMM3lWRmU1cXlN?=
 =?utf-8?B?dHdVS0J3Q3ZJZjJzUzNkZzNCL2FvN3RINEZUa29xa3F3VEtSRjgwaDJwZjBa?=
 =?utf-8?B?bnV6R3czVmpqckhnVkxLMktnekVFdFZLVHZKQ3h2aDZvMm1DeGVESmtQRk5n?=
 =?utf-8?B?WEE5TDlabHlkUklWK2NlNEpUT3Mvek5aemNVVko1bDNtd2RrUlRwM2VMQ1ZU?=
 =?utf-8?B?bTRhSFJxMzJBT3FPaHJUemJlQWxnUVB3Z2p3aUZYcTVvbmpPR0twaU9FcHZU?=
 =?utf-8?Q?urte+pcSWtpVTrgM=3D?=
X-Exchange-RoutingPolicyChecked: AuaXGaoZQPgMdi6r0Kt1awTUZ8/h2KZbYoq8VAgOD0Z99vw4RxYOIBvkQz79efvN4cJH7PN0UEzmpwdK6Wx+iHW8sAqYiyZyIy5TaUBUZ/vLp6dA8raq6WZ8tnzBkQXLfQuPy+tV/u05fY42C1y3hZV6fui6O7R27t9Yt64CXbRxca4cCC52Hchz6RC7X9w8itGEJbSh9pokbysBAlMAVLIdD0TnnpoAahQN0nqvoKcULy+clzV2TLw3YdhnXCI5LJqOXJvh/+HdmAO+mwBW8yudEeOA08WY9Ap0UEV21EYJJ4iU7rk9X+5IyeRPvIEyNMWLfXo5zLFBksExkhE85w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 62747ab6-43bf-415e-36d3-08df552040bd
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:41:52.5447 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /cJSb9OGQCaeXWWg8W0FXIjoQ+adLUVWw2634EWgpFOwCTht/NIyS1+kHYptmF65MFRDRHAefTzfZpPjUppZHfznQaiYVxAv3joUBF8dLRA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8309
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 9:09 AM, Aaron Ma wrote:
> During system suspend and resume, affected adapters can lose firmware
> DDP, Double VLAN Mode (DVM) recipe, and offloaded UDP tunnel state. On
> PF reset (PFR), ice_rebuild() only repopulates software tables via
> ice_fill_blk_tbls(), leaving firmware state unrecovered, while bonded
> interfaces promote resume PFR to CORER and drop offloaded UDP tunnel
> ports. Concurrent rebuilds across PFs of the same adapter also race on
> package and recipe updates. This was reproduced during suspend/resume
> testing on Intel E810-XXV-2 (8086:159b) and E835-CC (8086:124a)
> adapters.
> 
> Serialize PF configuration clearing, package reload, and UDP tunnel
> replay per adapter with adapter->rebuild_lock in ice_rebuild(), running
> ice_clear_pf_cfg() before package reload across all reset types. Skip
> rescanning package hints in ice_init_pkg() when reloading the cached
> segment. On PFR, reload the cached package, verify DVM state, and
> restore default DVM recipes under hw->tnl_lock and the firmware change
> lock when the package remained loaded, skipping firmware writes for
> recipes that already match; if package reload fails, DVM mode is no
> longer enabled, or recipe restoration fails, fail the PFR rebuild so
> the PF marks ICE_NEEDS_RESTART rather than running with inconsistent
> firmware state. After a successful PFR or non-PFR package reload, clear
> cached tunnel ports and call udp_tunnel_nic_reset_ntf() under
> rtnl_lock() once netdev registration is verified.
> 
> Also clear vsi->netdev under rtnl_lock() before freeing the netdev,
> verify netdev registration under rtnl_lock() in ice_ena_vsi(),
> netif_device_attach(), and ice_update_pf_netdev_link() during rebuild,
> and stop the service task before probe error unwind, driver removal, and
> devlink reinit tear down hardware tables, package state, or the shared
> adapter.

it looks like separate issue that was interfering with your original
purpose of the series, would be nice to split into more commits
(that would also allow merging a subset at some point, or allow us to
see the boundaries of the scope easier, also 133 added lines for a fix
is rather high)
(that would also let us dedup/share fixes for the same problems acros
different series (IOW you will be able to write "XXX problem is handled
by YYY"))

> 
> Fixes: 462acf6aca85 ("ice: Enable DDP package download")
> Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")

most of the time it should be just one Fixes tag (the oldest)

> Signed-off-by: Aaron Ma <aaron.ma@canonical.com>
> ---
> v3 -> v4:
> - Replay UDP tunnel ports on both PFR and non-PFR package reloads, moving
>    tunnel port zeroing out of ice_init_pkg() into ice_rebuild() under
>    rtnl_lock() after verifying netdev registration.
> - Acquire hw->tnl_lock and the firmware change lock around
>    ice_dvm_update_dflt_recipes() on retained-package PFR, and remove the
>    ineffective Set Port Params retry branch.
> - Call ice_log_pkg_init() on ICE_DDP_PKG_LOAD_ERROR during PFR before
>    failing rebuild.
> - Clear vsi->netdev under rtnl_lock() in ice_decfg_netdev(), verify
>    netdev registration under rtnl_lock() in ice_ena_vsi(),
>    netif_device_attach(), and ice_update_pf_netdev_link(), and stop the
>    service task in ice_deinit(), probe unwind, and devlink reinit.
> - Update ice_init_pkg(), ice_update_recipe_lkup_idx(), and
>    ice_service_task_stop() kernel-doc, add Fixes: 8a37f9e2ff40, and
>    document the non-PFR and failure-handling changes in the commit message.
> 
> v2 -> v3:
> - Scope rebuild_lock around ice_clear_pf_cfg(), DDP reload, and PFR UDP
>    tunnel replay inside ice_rebuild(), clearing PF config first.
> - Defer ice_adapter_put() until after ice_deinit_dev() in ice_probe() and
>    ice_remove() instead of stopping the service task early.
> - Preserve cached package hints on reload, clear cached tunnel ports under
>    hw->tnl_lock, and replay UDP tunnel ports via udp_tunnel_nic_reset_ntf()
>    under rtnl_lock().
> - Restore DVM port parameters and default recipes when needed, skipping
>    firmware writes for matching recipes, and avoid Safe Mode log on PFR
>    failure.
> - Drop Przemek's Reviewed-by due to substantial changes.
> 
> v1 -> v2:
> - Stop service task early in ice_remove() to prevent use-after-free on
>    pf->adapter if rebuild is in flight.
>   .../net/ethernet/intel/ice/devlink/devlink.c  |   3 +
>   drivers/net/ethernet/intel/ice/ice.h          |   1 +
>   drivers/net/ethernet/intel/ice/ice_adapter.c  |   2 +
>   drivers/net/ethernet/intel/ice/ice_adapter.h  |   4 +
>   drivers/net/ethernet/intel/ice/ice_ddp.c      |  14 +--
>   drivers/net/ethernet/intel/ice/ice_lib.c      |  16 +--
>   drivers/net/ethernet/intel/ice/ice_main.c     | 102 +++++++++++++++---
>   drivers/net/ethernet/intel/ice/ice_switch.c   |  21 +++-
>   .../net/ethernet/intel/ice/ice_vlan_mode.c    |   2 +-
>   .../net/ethernet/intel/ice/ice_vlan_mode.h    |   1 +
>   10 files changed, 133 insertions(+), 33 deletions(-)

