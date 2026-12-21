Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E20C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NPWJ1R44;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hTCPJTCD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FF73605D2;
	Mon, 21 Dec 2026 14:03:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qd3J-JAalo-w; Mon, 21 Dec 2026 14:03:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4132560621
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861788;
	b=Ma+9ZsaxxRWrlnYV5CrgylEKlEtxIinCtKGlIOoS3D/r64Ijft11NFyNAnHTuoOt/IsD
	 cugtdLc1U7EX4GsVZn4S0NXDPf16cfvkfRrLoWAcmLg2PR9A4i1k7/S/QyX69094QVOQX
	 m3BufmiPLHE3qH7bJ84j/FcaSDjrck2CyDXi4HQLh4/Gk1gE4nS+GUNwRiTUd2CEBeen4
	 /cJMmVO8tiy/F7XiQBcxs8MKHXsGFKRZegQX6DHRZUKxCtik/CoKplWePxJmdhXB8ThRF
	 YzsKVw1bIIm+7GWw+HJaiPYr4eE0x2h7fhA4C6aloXOpq5k0HPFNQv7JRKtU98+Lxew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861788;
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
	bh=NOEA/0Dj8em8fyL7TjVyGF6PYDnluYQq/MI8jTnmcU4=;
	b=C4AzAbTo3lyQmXhN21UN9Wua2kKEUeFD0c6+FKe+Cs5ApTmDuWjreJObHcvpaCemJ2vn
	 96UYvsnbgt6rGOP2wVg0SPrVKUY3xHbZk/phyN8STRN/AavsoR6BkqyMgrG/ijTehMS3A
	 CPDhdUCSXpQB/EUry0u08kK9LCoZn5fgPJDiaqKqzEvHgVdBYPgXAVEnqv2bxu7Oc+3RC
	 NaihiVR6USTiv7NiT7AM2N5StMfBoCl3nPTmKuHPFrrGiI5aOh3PQw6UQH7WqdLJ8em3n
	 EZoL0pT4juAqIenqcZTfDbguoZ2BWz8Qmnok71rTWtg5zWh6gw0UxYVfBEJLvLi4N9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861788;
	bh=NOEA/0Dj8em8fyL7TjVyGF6PYDnluYQq/MI8jTnmcU4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NPWJ1R44/jTI1iOMPfmoM2ASEYdaEF8ZdFD3XLrm3IrDUh9pSGjc6TRsFxusKcbqP
	 nJ4Af0kR7hlHnNoGpZSbF99nVILqpts5NrVyF9WY9hiP0FKizn6ZycyCr01VRY6V7g
	 pWBbh2XlRTadNajjYGjagpfUk1Rm3pAA2bICpMphaFjhpER+jHVx6tLFYul3q6TO/k
	 nn1zT4ACueXZMAYpwuOPva26ng5xffZPlOpJDXSRQ+b8xeiJhnntFrokEwwpfe912B
	 nf3nJEkNin4V/CENkykpiJfFRF27N0q1KdRfqLnDI1LazIWe9w90XWC7iKplf+5+u2
	 j0yHSC9X0LTUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4132560621;
	Mon, 21 Dec 2026 14:03:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E73A30A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:03:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3FED940141
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:03:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WHb-4H2CqCXy for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6C7D440120
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.5
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.5;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=hTCPJTCD
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6C7D440120
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797861785; x=1829397785;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=eiZGjXIeelJudWZC4LEu2hDwgfx0BiHwIQpz1d5MleE=;
 b=hTCPJTCDyu+NQPvtK3yHwM4j8ILWCv85xv5Jetw27VC+Ysz+3Ee95xXb
 70N/aV+1DvnnFTQG/cGkTxWDWET6XtAuw1syLiUo8CebRLZ63DiuQANuE
 cu0FzIjOzwDGOSuj81BwdT70e04fpbZX7mMgtjdf6/6REZZwEIjhyK6T0
 HgzZZZd0p4XWg8Y+1jz9QsCNeAPyIDKnKYfMDLgTazHuTTGKW8ET6118k
 lqgBZXqxdU1rQq5mV0kA0WDdi0RPaMmL4LJ2Vzrk5o3cwo+WDBVr9Dy16
 4UbL/MakTduO8FqfGq7IosfNzvHBjlsrqkTt6CAN6KzKw6Lx8dJoW4bzz g==;
X-CSE-ConnectionGUID: 15E1zM9lRweurus1lBt6bw==
X-CSE-MsgGUID: Z+JKiQd0SrO9quSZDM8vSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="961239"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="961239"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:03:05 -0800
X-CSE-ConnectionGUID: evMLh4scTI6JZsrDn1YlZA==
X-CSE-MsgGUID: UgW5DMeHRxejjh0zmtBYfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18901996"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:03:05 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:03:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:03:04 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.52) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:03:03 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by BN9PR11MB5241.namprd11.prod.outlook.com (2603:10b6:408:132::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:03:00 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 14:03:00 +0000
Message-ID: <72a7ce43-eeca-4c22-8364-8e47852a33af@intel.com>
Date: Mon, 21 Dec 2026 15:01:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/5] idpf: fix completion descriptor stride for
 queue scheduling
To: Konstantin Ilichev <konstantin.ilichev@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>, <przemyslaw.korba@intel.com>,
 <aleksandr.loktionov@intel.com>, <samuel.salin@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-2-konstantin.ilichev@intel.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261219002359.3255522-2-konstantin.ilichev@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
 To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|BN9PR11MB5241:EE_
X-MS-Office365-Filtering-Correlation-Id: bb233050-d985-4d0f-5f4d-08df5f6b1f24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261028144727099003|261022075727099003|261022105027099003|261022113327099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|11063799006|56012099006|4143699003|5023799004|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: AokzyJNtcbLGBqB/Gv1YCgNyy1S+QIUCXjf+welYNvbCqF0o+duWMDfz2x8O4YqEZmxTEreuCpP9xW+RVJke/4RP6fVpmCMoAP7LHUF0W3jw2zaNlF4QXiNQ3AOgyYVTPNolDOJTralHNvjiXadPS43dnJh7/HuHCRuobTGFRmrElY5Aqat8qnyD5r1LqB0Qc1p5d2yHwhtJmm4runZHDd14LEKlyOVjhkrz29uCLemH34zhJ050xUwRMlauakEhp/ch3qugscaEHPUNDPZc70GtKkDPwFszibDtgaWm95nM3IR0V8vnqBcvi9KdjO2+WOS49Ba4QNXJzPqsO6Hlx2WJKKgIFeZnoQ302k8u0iDbqkdw+4ftLk74b1RjNl1owPEOJoFeDtw5MPa2lnCVnx8hXjj1ToW93pRw1nMmGQHdd6UsO8OTOvRD+H7vPDPNcBXxYpM+ifB7RpHuoq9zyV+QUCk346BmNRGih8JKfzB1cXpJqHU9JFx4rSDB2LtRwhUXTSAub/qUS3vhIFonF/twCvJq2E8H3h5pwkEv29HbP/a/WAi8OSqVwU1DR4QZ3ogCa7K+AXSQsGQIehUtTxp8xCSVHlHIYoRjszCyZVgrYoGeCTsqa9XLnh4678a9ZWTr+9sDxqdh9nDUs9PU4yc8VWZqV/7ssD4aNfLocS8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(5023799004)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1pWWG1HYmJpS1h1alMrZDdTVTQwaU9rQnBuWjlFVy9iK29meFNLRXFDQmU2?=
 =?utf-8?B?WW5nS1dxRDBIalZWcktyUHBTemRadEZEOThDTzJuV1N5b01vN1pBWDQzYzRJ?=
 =?utf-8?B?VDRGTVQvRDBjWktvRVpoMXc1a3VDTGtnTVpOandodkErK1U0RmJOSDFIbGg3?=
 =?utf-8?B?U3lhVTFzRG1GdHRvZytBSHdBTjVNMUlMaVJzeEF0dlJiSVVLTGZndUJJa3Ri?=
 =?utf-8?B?ZjBIampDZHRTQWhWREl6eExlMStRS3ByVER5eG02K092WmMwaGhhUjhJeEh3?=
 =?utf-8?B?UVdadUhuR2ZjQkNMVmNqdFFtekJrRm8yOGUrL29WbHlJdWdoZXZpWS9yK3Jq?=
 =?utf-8?B?M3RlYjA4NUdKU1JCMlRHUldhNlVmblRtUVRVUlZIRml4U0pZVy9nMTIzMEdI?=
 =?utf-8?B?bERnRTk5RkNuSDIzZnU5dTU2cDBsR2RObGhVMCs4MmNqUVpPUzFiRXRBRHBu?=
 =?utf-8?B?dUhEd1J5VVNDdzJHWkRLSW1iQWNOM1F4bUhJWVR6ZlA4SWRIdXB1K040OXJa?=
 =?utf-8?B?ZW1VUklldVgwdmF2QlVDc1VEdjlrZXpQekpNOFNaNGlxZ0hJa2xlenlPbjl5?=
 =?utf-8?B?bUJxbnR2OEhnTkRjZGZGekRHM2t1Y3l4VWxIb0NMVkZoYXZoNlZpVlZORmFa?=
 =?utf-8?B?bXFNYmNFN3dreVk5dFJRbXVkVjZzSjQ2a3h5enpieHo1M043SFhid0x2azR1?=
 =?utf-8?B?V1YyTHcrVFZSaWVSaHpsblBaY2VnbnRMamFjUnpTTnZqMkpkYTlvWnZJc2p3?=
 =?utf-8?B?ZFk3OEFXYTA3MSs2b1ZZWTVYOFd4V1o2bWFURkJjb2J2OEJpcjN0Q0dYdUZI?=
 =?utf-8?B?c0taL25WTTRuMnBsYmVycktPcytDZ1FSeGx3UEJWb1J5SDczc0pweWVHV25G?=
 =?utf-8?B?dW1YYkxVaVIvdUVTNmhQQXJkMC9ZWlJ1UXoydUtZUWF4SzJYQTRwYlRCcXBy?=
 =?utf-8?B?SnlBVmU5OWVLbUZqWExLSExMZzAzaVZNVW9UNWFLUXFmUjczWnhWVWlDU0kw?=
 =?utf-8?B?YmMwb01QWDNOY2dMYXFmVVNtKy9mUnhYWE1pNTg0MzgzZmJqb3ZJSDR3ZFQ5?=
 =?utf-8?B?OGpOMGxZZlJUM1dVY1JSN1NYYXBrNmp1WEFYcDI5U3AzVFE2U2VhTitYTW16?=
 =?utf-8?B?VEN5aDZ4b3VLUUxWWnNhWnVYbHl4aUY3OWJ6OUdIa2JxQVR1ODVKdUVqTEhV?=
 =?utf-8?B?ZkkzcjJjVGYyVG14UGJhbFBISlc2YkdnaHNwRWIyRS9aSThMRDV0MUtneldK?=
 =?utf-8?B?K0pQRC83K0JPSCs0c2hoUlg0MVpkdytyNHNzRGE5NGwwdytuUDFHMXVwVmUw?=
 =?utf-8?B?VW5ESVRSMUV0aVRGaGwxa00vQU12S3VjWXVQdW9QVlJaR01ZRWlBc0JYVWtD?=
 =?utf-8?B?dXNja2R4N3p2QVI4VzdjeTRvREJkeUZCbmpsdlNDdjZXbE9mdmNLUGJ5UGQv?=
 =?utf-8?B?Y2NmRlY3U0Fab0lRSjRxU3hTb3VSS09CMHhTaEY0YWsxa0FITDZ6djdQckxF?=
 =?utf-8?B?VW5YTXE2dnlJT0hvTmFtWmF2eHIyeUtMV0lCNFI1cVpGVFRjRU93TllhNmNk?=
 =?utf-8?B?cVNTVWt2VUFoRzEyM2Vld0pHc2R1Wnh2cEt2TUUzcno5OS92dU0vU3A2RUhH?=
 =?utf-8?B?SXJheWxuWXY5WEpOUDNnZGtkM1VZTEJ2SFdMeTU1ZVNQS1hhTmV0YWpLd2NB?=
 =?utf-8?B?V2g5Q3RnVTJNK0Q1ZzEzSkY3VHRhdGZDVDJ0clhQSGhHc0NBcXM3REg4Z1VM?=
 =?utf-8?B?c3lZRDNBVEdDRjFWZ3VWVWVqSWN0d08ralpLdHZLTzJGbDR0ZGt5cGdxaC9t?=
 =?utf-8?B?NTI5SGZXMW5KOUIzVlA2L0JHWWc0TTZwNmFUQ2c5ZUNnVllMdXdTRzdOK3NL?=
 =?utf-8?B?M0c4SWU3cDRHaGlaOHV3cU05WDM0bkducnVyTlV6Ui80Mkw2LzRnOWVyZExo?=
 =?utf-8?B?bytHNVRoeUJkY3NUNHZrbHcwMGlqd3lRZ1hOVVdHTWlOcyt3TjNONDdWMXJ2?=
 =?utf-8?B?SGgzdWk0bkNyTENJSUN5cmQ3K0hodUFEZGhtLy9nYkF1VjFsYXZXRzdTZVpP?=
 =?utf-8?B?YlZFcXQzbXZUcjNGQ3BXNEpZRnM5cHdRbnBySTZsVVFBRVJSZ0NMSVVGQ1Jl?=
 =?utf-8?B?WnhJUDFnM2FjRHpZdnlteCtTd0FjaVA0cmI5ZU9HUWhhckZyZ1ViVmtCb3Y2?=
 =?utf-8?B?ZXlTSng0Y3pUV3k3eWxoN09FWFBVZ28vWld6cTBCRVlPSGoxYkNNZnY4a3Jk?=
 =?utf-8?B?bjB2ei9yM0xjc2xuY0JkSnRFOEl5WjFVc1lObDdzQmo1VEo1WmU1ZXJxZW5y?=
 =?utf-8?B?QnBtU3F1NE53ZnByZ2VJUE9zcFB3SFZvaHVTVWdYT1FZbFJPMnAxY1MxZXNM?=
 =?utf-8?Q?d31UsPaAQy/tLgfk=3D?=
X-Exchange-RoutingPolicyChecked: eI7U29DPgp6Sb3itXtWUOeLV9p003HxW/Y5pGjf1jrCZEVMayOnluIWeWGMWn3JfpYJL3vXpZBVyP4xQXoRqHgv9MkvqEKQ0/JVbE3V7X3nfiFp8QnRdRaO2/lIl33QhiunOpxy7NXGkkP3hiNT2W2epLkyL7swIZ8+jBpC1zncbLErotKXCPxdJ8Dg3qxS/TtGjWGS7fePu+5Z6W9W69cd5WH8Tf3BB4cRcU8SwEBvW94Gua1DCBq2H5hS2FJ3twvoL2GyNfHqT/ggMs9tVMJ6e4ehxJIcdSGey1SufyiRLOWVVPrl8VHdjlvLD5+XDEYlgW+r72OzWRVNCjXiO2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: bb233050-d985-4d0f-5f4d-08df5f6b1f24
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:03:00.2088 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Add2U13GwPtvSurwF5vcTg0Q3zGzacubLqjKX7dkInxT6zvGuABS3WRtK9ARATRjag4rZuCtz1tMFcPk2fSH+38HTHo8aYZ7OEz9z2TpdRs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5241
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konstantin Ilichev <konstantin.ilichev@intel.com>
Date: Sat, 19 Dec 2026 01:23:55 +0100

> When split Tx queues use queue-based scheduling, the completion ring
> contains 4-byte descriptors. However, idpf_tx_clean_complq() walks the
> ring using an 8-byte descriptor pointer.
> 
> Regular split Tx queues can use queue-based scheduling when the control
> plane grants VIRTCHNL2_CAP_SPLITQ_QSCHED; this mode is not limited to XDP.
> 
> With this mismatch, the driver skips every other descriptor. Starting from
> index zero, after desc_count / 2 advances of the clean index, possibly
> across multiple polls, the next descriptor read is beyond the allocated
> ring. A generation mismatch stops the current poll and can stall Tx
> completions, potentially leading to a watchdog reset. If data beyond
> the ring passes the completion checks, the driver may instead clean Tx
> buffers using invalid completion fields.
> 
> Select the descriptor size from the completion queue scheduling mode
> and use it for both the initial address and subsequent advances. Read
> the completion fields through the common 4-byte descriptor layout.
> 
> The mismatch was found by an AI-assisted code review and confirmed by
> inspecting capability negotiation, ring allocation and traversal. The
> issue has not been reproduced on hardware, and the fix has not been
> tested on hardware.
> 
> Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
> Fixes: cfe5efec9177 ("idpf: add 4-byte completion descriptor definition")

This tag is wrong, we never claimed to add queue-based support for
regular Tx in the XDP series.

> Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
Thanks,
Olek
