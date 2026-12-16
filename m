Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFA3606A331
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 21:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JAlGfmfE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H1YkcRPn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 867AE60B36;
	Wed, 16 Dec 2026 21:27:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y6sENIUAu2Tv; Wed, 16 Dec 2026 21:27:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A18FC60BBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797456443;
	b=Cv9IpIlVnSPSPA+me2CaXj15+Oaeup89K9e1xzAsoJKejISYv1M5zsnJNGOifi0WM4pj
	 lVgGdCAK6miAD3MZa/6LDAK0GN2EWxB8dWQvyjYkXpMCCAG9dj7ujF+Do9uCwCcWLL2Mz
	 xqLsA0NkE3Las1KJq5rFjfIRfa8zMCZz6ptENwYsae/e7Txa8SoArcWm+hNriv61LF+cr
	 ZzqLv/6GuTNbNdJD1MaTPsgPJ6H/D2qp7xRbIeENdQI1oGVTrYukuiAK2SzDsc/SPyTWQ
	 Vaw3pHCc/ZNbgfQqWqLEQQNg0Daihjs5KzxzY7lOOKRmIQaHiRjwQhbz0kDLeLcf3tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797456443;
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
	bh=zaGt0i8N3q1J3bXiXq0QA6zXd78q6pdFw1KNnDdmWfw=;
	b=YcEU7kZOLCr0WsWtcRX0lbaaQA6ZKce0lrc1XAzOxtgit807pqgpKYocSCJHy1iBoXaP
	 DJVLaG+P6YY63hrRjAZkswz/o3FNi6btIDt689NYOjbIX1YPqQKDU46+l/LNXAkWgmNQW
	 z5E5zmVgWBBY23sbprHVNnDaRVdpefsVBdndTIfnFviFUVvYXCdlI01BH8D7RdvxTb/e2
	 FOMmCuVqHm00GDP9z1XTAPDy6v/pI/5CGM1gIoI2AHsD5YJYGfcFBa9yadVo7u1/M3Xyr
	 nUN5q0+x6OJfK78gC+D1fJG5k2plQGuYB9XKxlVCWTYYiTQBWqbf+qYBlS72Bw9EHvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H1YkcRPn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797456443;
	bh=zaGt0i8N3q1J3bXiXq0QA6zXd78q6pdFw1KNnDdmWfw=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JAlGfmfE4O05FNhC0hfgdPVt3sL67xRy0L65QzIxXjqS/59RbNeYvcrz4q+RQzQWx
	 biBmgRyoMEpk5nLR+bDzwRJtXd+YDDdzWExOV5J/6h01JU7JdfvvBPECWG/iH0xsi3
	 CfsFTfetxfH8oZDPD7s3HzdcaFh1WAI42lcyiuGG7lsoeOqun5ogqqoIoV1ZYJr7pm
	 SkAUWgY/HYw/U1naUdtGXTp/zPTcjUqIOfwlsAPvZpVigZQB5l02FSEnQ6hEHGTS1w
	 JBIrvyepNHKTlUc5c4uDI74zuqPeeaZeDK/W03bd5A1aEUk1+ZmPsP1i+5YSEPaBxm
	 NS9qqMESaVW7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A18FC60BBC;
	Wed, 16 Dec 2026 21:27:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FCED2FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:27:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31B9D60BBC
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:27:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Ybi9LEz9fUf for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 21:27:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DC69660B36
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=H1YkcRPn
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DC69660B36
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797456442; x=1828992442;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=zaGt0i8N3q1J3bXiXq0QA6zXd78q6pdFw1KNnDdmWfw=;
 b=H1YkcRPnI3AsuzEB5a+K5r3F8gdbyYkVKfjEb4eLpHPph+IVMx/mzFZN
 3C5x/PR0gXAno4pLYhLxRzSC7ow+5oy6sFFKQDZjAuBkjzdzFiL0sPwm1
 HIoEaYOuC9ZM3nILIS2wImr1WSlU3wmVZ7Pam1hVWSuxj7DjhyM/h3zsK
 MJKZ4U46A/1i1nslaL0+S6TnUPIxTeaVxh29wVHUJwCqtAGYxpWCGR33O
 dYgnFHKHGr1rKiDGNsp6ec3tMnyIbOIoFRXSeEvbiunWbGrLPHrKnUD+h
 ftpPyhmCL5YrZPf47KiU1pOJ5SJZ22xjdJjf7Ls6y0AtWTguj3bfY0orE g==;
X-CSE-ConnectionGUID: xoe2WlmRRhKjXE5Jp1x4yg==
X-CSE-MsgGUID: rC/UuRXFR3OPh4FmqHmPzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6609395"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6609395"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:27:19 -0800
X-CSE-ConnectionGUID: wN7ltUgBQoKcatXu62HhrQ==
X-CSE-MsgGUID: fxHtbmNrSly2eAxczeJUmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17723349"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:27:18 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:27:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 13:27:18 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.21) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:27:17 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by DS0PR11MB8183.namprd11.prod.outlook.com (2603:10b6:8:161::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 21:27:06 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 21:27:06 +0000
Message-ID: <ddb3cc28-4034-4e28-bda9-ce655bddf5fd@intel.com>
Date: Wed, 16 Dec 2026 13:27:05 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 5/5] ice: use struct timecounter for E825
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-5-04afed17f504@intel.com>
 <sashiko-outbox-269715@kernel.org>
 <c13802ec-bf9b-46e1-b0fa-7e75bbe4e11c@intel.com>
 <2546c97b-2e67-4bad-a776-2272ddc401ee@linux.dev>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <2546c97b-2e67-4bad-a776-2272ddc401ee@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P222CA0027.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::32) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|DS0PR11MB8183:EE_
X-MS-Office365-Filtering-Correlation-Id: a37f4559-b95c-49a0-d103-08df5bbb5568
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|4143699003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: +/k2IyR1Ktf3noUIVb6wXWv3e9Phw7bUrQEV4BvfXPt9EJmMyj/sH46OKw7BZIjj/m6hiWyi+0X9bEIP/7vf+YHesdBRVM1oKbjtfipuccz4jixS/qIor4BuDjL7AQFb60ND2d3cu44ihL0TMp7WEeBoxooAVhr8cNw3qAvLKl4/GpJBUqktSb0FjQ2Nwlaj6Z2n7ATyHXRo111fySxJcYT8uYC0EfEIGJ5Pt5GVTaUcZBNIVaSs1Myum7WxJbMEFvBB/ZzYYG8WzxLbCjc+Ifa/ICuwCoMXq9G6Oqmdu3prm3U4ho4IrnN/hoIuhb1oTA4Rs0Ng01Rl5DFRNNaSj/DA8pF7y4XpqZilxmxJEl5Ft5COgPjB36vix78/OrEHK+1GfYxo/Gerwf9PSOz+RKd+D3MIn1oQTcgokVZyUabsc9LlS+0gcEUFa/Ua2VEpfNGu5Ax6Pyp0Z1W/p4P7e9K6/RdJBzpo49zJTxzrF/SsQ3pe3uwvS3pdPRVvqT01+cxv+ysDXQmuuZqwxDoliGxUU0N5liuN9Ie6Ue/mXiwRN+ENUbkNp8fDLpC0F7fptBrbJHtFxGFKf3/QieVsQeaKqhIzWvIO+7EztHa0A3NZAwjQopnupIZPS2Wdp4CSPlxwFzpE89mxwRa1cFCXgelGGAURzYVg1bvMitAXSpk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(4143699003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZXc2U2hLOENsUytPMlpKOU9yZkpuSFRUL2xxUGFpd2Q5V0pUeTRiMWcwWDNO?=
 =?utf-8?B?aHRLU2g5U3FUOFNxNHpVYUNXMXFMOUVnQ2JyQnQxTVg0bHRDQnY1NmdEMVVY?=
 =?utf-8?B?eGowTG83ai9lb2g2LzRPdi9BTjZpdStPWm5JV1I1Y25GK1JVR2VUeUJBSVNG?=
 =?utf-8?B?RHdVNzlrZjVZN3F1ZWRJQnlNRE8zRGpRRk5yWVczaEZweW1jRnVnRTRyTmpi?=
 =?utf-8?B?VlQ1OGJjOWhqUXVvenBnWTNoMkE4Qy8xWjRsTFV2aVIyY1RUWWtIcDVMNWFR?=
 =?utf-8?B?WnUvelFkNkN1MGVpTHJSOS83U1p2NHJWcEllQU5zRnpERmZFek1xL1pSYzFW?=
 =?utf-8?B?cWh3WG0wY3NyeGRzcEZ0SDZhZ0RzN2Q3dE0zQjVtOEUrUXFkeDRDOWpDdGpX?=
 =?utf-8?B?amxZNnExeU05R2cwc0lWL3VyZ3hudStNcXdXU3BieG5ZYll2RWVySFdMVElM?=
 =?utf-8?B?KzU1VzIwQ3d5ckhnWHhGdXZXV1doRW1sWUhBWGNzL0ZVTlMybHYrQ09TU0c3?=
 =?utf-8?B?aU11Vkc3UTRyQnAzNU9DVGhlSVk3MnU4Y1ZNcGZ1QTJZUVVJZlhVcWJaV2lO?=
 =?utf-8?B?R1pPQXRsVTBXQTVRZkZ2UDZjUlVSa1RmMGh1ZWI4dWNENExpbnJ0TW1pcDRL?=
 =?utf-8?B?a2xzTSs3UWRWOUYvOGlXeW43RjJldWoxQjdYK0V3c2lQYUhtSXgzMW9IT3Uy?=
 =?utf-8?B?WWVWbTBYY003dzBHM2o4WDV2a1dnWUQzbFg1UWFPdVQ2RFJYVFA2QjhvU0xt?=
 =?utf-8?B?Lzdmc25MYVZmWkttblR5Ujd3aWhHY3JsTUkzZEt2UHRReG1mOXI5Wkc0L2Zr?=
 =?utf-8?B?WThBRTZ4U3VPY3o0czNWZ1BCbzFZRG9NSkFUNXVaSWRHQWdqWUxneU51VmZa?=
 =?utf-8?B?bjZ4NUI1RmI4cmxXL3VoTTRQZEtZcW9kcDRPMUJ4dGduWXZRMFYwVE5nZkxF?=
 =?utf-8?B?b1pyRTN4ZFFzcjNGV0l0YXlQejJXb0lCNjQxNFF3Qms4Mzc1Mm1JZ2NOcGdS?=
 =?utf-8?B?QUlYUGY4Y1FaZDlmdkk4Ny9PMEM2cndDd3h4SEV6YUJ1eFZVYUlvcDFEL09t?=
 =?utf-8?B?d0RaSVRNZi9MM0kxOW1DY0toVVBpVFBuVmVkTzhFUE5MalMrTmxnTEx5NVho?=
 =?utf-8?B?dERZMGM3TzAxQWFHdlQ3aGU1Tis1ZUxMU2g1alRXcFAzZU5GMCtCNlM3enpr?=
 =?utf-8?B?bUtydktjNzRhYTByWFlaRXJiZWtHckorMjFtVnErV2JleW5sTEtSOFVXbld0?=
 =?utf-8?B?djhJOXJXaUpnUzM4WGU0MG9lQktxcWozN01WeVIyZVZuRi9GWUREcHIxalhi?=
 =?utf-8?B?dTh2SGo5Q1Z4cS84WGVmVlVMUHl0RUlRTVpIUUo2V0ljSDcvbGRVdWlXaWtQ?=
 =?utf-8?B?QkoxVXo2Q252SWQ2elY0ajdZSjNEL0tKclZGUzFoOTV4cjlWYXhmTFp2cmcr?=
 =?utf-8?B?ZEhsWGkxcTBHU0JOM2JodGU1VDNKSTZDM0NpMm1xdkRkY2IxTkU3KzJVenVY?=
 =?utf-8?B?THhZQlRVd2FsUlZjUU5keDg2L0loYTRGdnFZRWplbFg2a1Jvb3Q2bGxyZURt?=
 =?utf-8?B?cGZkS0I2UXZoMEVwQ1k2em5ZMGRwUFcwOHVKcnZLZXFWVFE1NFl4SVFMWXNk?=
 =?utf-8?B?eWFSQy96aFVScnJYNW5oNHM3R0FNNVZjdGYxVmw4MXgxV3ZCYkZMdHFkQU9S?=
 =?utf-8?B?a3l4Q2JNWWxsWXBoUy80T2hLRWFTM3dobEFoYWFMNmg0QTZyNnRiTW4waC9m?=
 =?utf-8?B?cGpIaXJLSW1LS1Q4V3Q0VFFJWnR3Uy85WU9UeFA4bVVnSUxJTXByTVgyQ1Vt?=
 =?utf-8?B?cm9rWDJCNzc0azdRWmRaZXNzdm5icWhLNWF6NTc1MjE5YjRUR0hBWHFrTGhw?=
 =?utf-8?B?ZVI3Q09jYmU2TEVRVHE0WkxlRFVMb2hwTjJmd3JzOVlIZDdoWEZXTEY2d2x5?=
 =?utf-8?B?eUt4TWd2bENrRlZpaFIrK2lqNFNDRzcyNnRtVzdlb3g5UTFKemlKUWtLOFB0?=
 =?utf-8?B?ZnRJODZlaDZQeldtcnM3T2Y3SndlNTE5bFFMUHBzdmx2OFZuY2RkeG1PQUJy?=
 =?utf-8?B?OWpyVmM0VlRaYndQUnpqcWJiWEFpZUd2V3NjT1Jkc0VaMENrM1FMUzUwSFdQ?=
 =?utf-8?B?NnF5QUZLUlN5eUd4N2s5b3dKOERNWGJEUldaejJoMW4vQlFFNjVuNUFKbHpZ?=
 =?utf-8?B?cU4rVGhPaDBZZ0NwM25JbUlmRktGdWdlNGpjREt3U3pRelgwTmtnbXY1aCts?=
 =?utf-8?B?cTFNNUVjRUpReDV4ZDdCVkp2YmpjV1dXZVFiem9TOWpnTElFVjFaQnRIeFRI?=
 =?utf-8?B?dEVnTDVPRFlvRzh1SXRPSWYyTFo3OERzeDh5cGFJUkRHYjM4aU10b3Mvcmhm?=
 =?utf-8?Q?SYYQJntYkHvSn/gE=3D?=
X-Exchange-RoutingPolicyChecked: b0Np/hxtrsvVpUBfhodcJzF2mF9QJJMA2BtbgyVR6bqUBf3NLnqd4X0iroJJoJQciEa9tmpSfcBchZS6Oz64fnLaUCcO+3dnetVFzGSDDO62bNel3SIgcTbddvhiOz+XkevEYde7P2qVG5VRFOGOjLeIPUw4xSfGtEYCRt3zxH9QEHXRjd2FwtkYVuo9nr/dYhglUuiVfY4rh2lDaMTdRKjP378NRmVDQupMEMDkFAHq/eHOY2E4v41FSnQ7vCj3pPI4Tvdfhcn+TvfmUI4T5nvlo8JqUGWTPubKeWXtLTo+cFVeU3LI5F7zdcnbkk7+dj3hNNYk0zI5jeO63SzSUg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a37f4559-b95c-49a0-d103-08df5bbb5568
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:27:06.1450 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B1njUPmVvlzpV3J33OO4XN0hrst7BUr5xKxy4YFh3+Zm29hnhl4E+zIiOB/icODOgJjkkablje+2InNwt0/N41gIalThef7Oc6EwpaTjrxM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8183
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 6:07 AM, Vadim Fedorenko wrote:
> On 15/12/2026 22:00, Jacob Keller wrote:
>> On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 4 potential
>>> issues to consider:
>>> - [High] ice: 32-bit cyclecounter mask corrupts 64-bit PHC phase on
>>>    >4.295s gap
>>
>> This is known limitation of timecounters, which require that they are
>> updated within their period.
>>
>>> - [Medium] ice: unlocked ptp.state TOCTOU in ice_ptp_settime64_tc() and
>>>    adjtime_tc()
>>> - [Medium] ice: race in ice_ptp_gettimex64() and
>>>    ice_capture_crosststamp()
>>> - [Low] ice: struct ice_phc splits legacy Rx cachelines and loads unused
>>>    cached_time
>>> -- 
>>>
>>> commit bc625eb12a67a670d2988a1d889b8d4515c1f6f3
>>> Author: Jacob Keller <jacob.e.keller@intel.com>
>>>
>>> ice: use struct timecounter for E825
>>>
>>> This commit switches E825 devices to track PTP Hardware Clock time with
>>> struct timecounter in struct ice_phc instead of adjusting the hardware
>>> clock directly.  It updates timestamp extension, clock get/set/adjust
>>> callbacks, external timestamps, periodic outputs, cross-timestamping,
>>> and
>>> TxTime launch descriptors to apply the timecounter phase offset, and
>>> disables VF PTP support when timecounter mode is active.
>>>
>>>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/
>>>> net/ethernet/intel/ice/ice_adapter.c
>>>> index 29be4c7c7d930..469b1fa86e119 100644
>>>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
>>>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
>>>
>>> [ ... ]
>>>
>>>> @@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void
>>>> *init_param)
>>>>       INIT_LIST_HEAD(&adapter->ports.list);
>>>>       mutex_init(&adapter->ptp_lock);
>>>>   +    adapter->phc.cc.mask = CYCLECOUNTER_MASK(32);
>>>> +    adapter->phc.cc.mult = 1;
>>>> +    adapter->phc.cc.shift = 0;
>>>> +    adapter->phc.cc.read = ice_ptp_read_cycles;
>>>> +
>>>> +    timecounter_init(&adapter->phc.tc[0], &adapter->phc.cc, 0);
>>>> +    timecounter_init(&adapter->phc.tc[1], &adapter->phc.cc, 0);
>>>
>>> [Severity: High]
>>> Can the 32-bit cyclecounter mask permanently corrupt the 64-bit PHC
>>> phase
>>> when more than 2^32 ns (~4.3 s) passes between timecounter_read() calls?
>>>
>>
>> This is why we have a periodic task scheduled to prevent this, and the
>> reset path uses a separate mechanism to restore correct time after a
>> reset.
>>
>>> ice_ptp_read_cycles() returns the full 64-bit MAC counter, which
>>> timecounter_read_delta() stores verbatim in tc->cycle_last while masking
>>> (cycle_now - tc->cycle_last) with cc.mask before adding to tc->nsec.  If
>>> more than 2^32 ns elapses between periodic updates, tc->cycle_last
>>> advances by the full 64-bit delta while tc->nsec drops the upper bits,
>>> permanently shifting ice_phc_get_phase() (tc.nsec - tc.cycle_last)
>>> backwards by multiples of 2^32 ns.
>>>
>>> This happens deterministically on suspend/resume: ice_resume() schedules
>>> ICE_RESET_PFR, and ice_ptp_rebuild() skips ice_ptp_rebuild_owner() for
>>> ICE_RESET_PFR, so the first post-resume timecounter_read() spans the
>>> entire suspend duration (or sees GLTSYN_TIME reset to 0 after D3).  All
>>> subsequent E825 PHC reads, timestamps, and periodic outputs stay offset
>>> until a manual settime64 or non-PFR reset.
>>
>> Suspend/resume should probably do something here to fix the timer after
>> a resume.
>>
>>>
>>>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/
>>>> net/ethernet/intel/ice/ice_adapter.h
>>>> index 9bddf30e9430d..fa910c2a4b533 100644
>>>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.h
>>>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
>>>
>>> [ ... ]
>>>
>>>> @@ -59,9 +71,14 @@ struct ice_phc {
>>>>       /* Legacy timestamp extension fields */
>>>>       u64 cached_time[2];
>>>>   +    /* struct timecounter fields */
>>>> +    struct timecounter tc[2];
>>>> +    struct cyclecounter cc;
>>>> +
>>>>       /* General fields */
>>>>       ktime_t update_time[2];
>>>>       seqcount_latch_t seq;
>>>> +    bool use_timecounter;
>>>>   };
>>>
>>> [Severity: Low]
>>> Does placing tc[2] and cc between cached_time[2] and the general fields
>>> split the legacy Rx timestamping hot path across two cachelines?
>>>
>>> Previously struct ice_phc fit in a single 64-byte cacheline, whereas the
>>> 104 bytes of timecounter state now separate cached_time[2] from
>>> update_time[2], seq, and use_timecounter, adding a cacheline touch per
>>> timestamped Rx packet on non-E825 devices.  In addition,
>>> ice_ptp_extend_32b_ts() loads phc->cached_time[idx] unconditionally
>>> before
>>> checking phc->use_timecounter, pulling that unused cacheline on E825 as
>>> well.
>>>
>>> Moving the general fields next to cached_time (or putting the mutually
>>> exclusive fields in a union) and guarding the cached_time load under
>>> else
>>> would avoid both extra cacheline touches.
>>>
>>
>> I can check at re-ordering. I'm not sure a union would do what we want
>> here since it could still be too far split.
>>
>>>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/
>>>> ethernet/intel/ice/ice_ptp.c
>>>> index db29adc750770..6691f3f92904f 100644
>>>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>>>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>>>
>>> [ ... ]
>>>
>>>> @@ -1980,6 +2153,9 @@ ice_ptp_gettimex64(struct ptp_clock_info
>>>> *info, struct timespec64 *ts,
>>>>       u64 time_ns;
>>>>         time_ns = ice_ptp_read_src_clk_reg(pf, sts);
>>>> +    if (pf->adapter->phc.use_timecounter)
>>>> +        time_ns += ice_phc_get_phase(&pf->adapter->phc);
>>>> +
>>>>       *ts = ns_to_timespec64(time_ns);
>>>>       return 0;
>>>>   }
>>>
>>> [Severity: Medium]
>>> Can ice_ptp_gettimex64() (and ice_capture_crosststamp()) race with a
>>> device reset or clock step between reading the hardware counter and
>>> calling ice_phc_get_phase()?
>>>
>>> Neither path holds adapter->ptp_lock or retries the hardware read across
>>> a sequence counter, unlike ice_ptp_gpio_enable() around
>>> ice_ptp_cfg_perout():
>>>
>>> CPU0                              CPU1
>>> ice_ptp_gettimex64()
>>>    ice_ptp_read_src_clk_reg()
>>>      /* reads pre-reset uptime U */
>>>                                    ice_ptp_rebuild_owner()
>>>                                      /* GLTSYN_TIME restarts near 0 */
>>>                                      ice_phc_init(phc, T + 1s)
>>>                                        /* phase becomes ~T + 1s */
>>>    ice_phc_get_phase()
>>>      /* adds new phase to old U */ <-- returns T + U + 1s
>>>
>>> A concurrent ice_ptp_settime64_tc() or ice_ptp_adjtime_tc() has the same
>>> window, pairing pre-step system timestamps (or ART in
>>> ice_capture_crosststamp()) with the post-step phase and disturbing PTP
>>> servo synchronization.
>>>
>>
>> Hm. I'm not sure how to fix this without causing other problems. We have
>> some work to try and add proper state locking around timer commands
>> which could hold the ptp_lock for this. We could potentially do sequence
>> counter retry here.
> 
> seqlock_t + read_seqlock + write_seqlock is what is used in other
> vendors drivers with no issues so far. I believe it can be used here
> as well.
> 

Yea. I've been using a latched seqcount here after Sashiko complained
about seqlock, and it seems to have worked well. I'll make this read
capture the PHC time inside the latch.

Thanks for the review!

Regards,
Jake
