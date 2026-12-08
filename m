Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBE1606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 19:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=c0GTdVQe;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hUKBkOXx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6ED76606EA;
	Tue,  8 Dec 2026 19:04:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HSAiaMcvSbZ5; Tue,  8 Dec 2026 19:04:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 35438606E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796756689;
	b=k6wApctPbhwNtq1awKFR7fGC8kiJYtJAE5eAUh8x1CEZUl0GLYuV/H0jKQPfx4c07vlz
	 ZOP6R4GfAZ7Bi+xsbsw/ZkkjggZB9tyxqeB1aDNir401QEyjcxS1505Yd27Bhlr4XIKM+
	 Ly15LUexeIWkayAENI6s9U8gWnVrFpPAcUPsF3/bJ9a0+OCZbJs7tLStNbWGaRliiGzh0
	 fG00DVVEBHfhom8tP7UAk2lgmUXZdzA3FRCGN/gFPj9yM8roLtxDKoTWcV14Az1YnSku2
	 KpKGmWXO/04yWpBF0SXdJTElMEbeNA7UXPNSVFBnV6Nhg4wwWRdF7RQSzVUJAvBdfiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756689;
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
	bh=L5wlmmAn/knoDJRJAmJZyZk6J9qf8OqJ+rvQofXELLY=;
	b=j7MJPfrLunSZ4C1Iv0e1zXSAQl6Joy858O5GTD6IYXuHzhr5DJ6hGNeaVISXufjHryDe
	 F8B/NGemXBcYYkcHldLH+ufVnxUbCiM4bSMN+KadTYh0G2OtA/9kqmUpnFlYZXvTk0G8g
	 6/1zNkTi6Hl3mWCN+awXCK9m7yT21ElxtlpCAUlh1TXVq18ja1/3N1wxTiVbT5U97xElm
	 bBJqJTMwPv1RKDBWODi8hL8/QIaLwBBqNUSzhQUVTYmk/BBsNfzlc6oGlFEeDjHnECNvc
	 35i61YuvmwsXoa8P6IMsehTVO43aiKgn0y0WcRmp/WTd2Rxn95V9BGdTWke9Y8VJATg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796756689;
	bh=L5wlmmAn/knoDJRJAmJZyZk6J9qf8OqJ+rvQofXELLY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c0GTdVQeuzfvJMNidY3DLk7blF/+wjYfYoVSRo62au0UnGVoimkN+rQ0lGEsyYe0U
	 LPS5TJml6RgG6fYB9vTglo0g5v6bMkWo0RA0MtOvR8WawrDQ5ICo9lVbddoh0IepBm
	 la9gctW9G+t3s2nMfp46Vxr29pqgOtjmBhFKe6EiS4s72zkUyQQ0HsM1Ns/ZZQzO7L
	 LmBS8imXFLupesub8yM1DgDrD7oGklodhZxISjVSiG2JI+1cdki7ckqc3q0mbcPQ4k
	 FgJ0ejtfZV0s+9fIml/ybztQ2HkMNPwqsbOOqknKDl7cI+NExV2Aa1iBI84+6911H5
	 mIO/4KoLwYonQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35438606E7;
	Tue,  8 Dec 2026 19:04:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FB5337D
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 19:04:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E916C80F5C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 19:04:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IQyrSH3HDZWR for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 19:04:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6BD9B80F44
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=hUKBkOXx
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6BD9B80F44
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 19:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796756687; x=1828292687;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=L5wlmmAn/knoDJRJAmJZyZk6J9qf8OqJ+rvQofXELLY=;
 b=hUKBkOXxd2At0GOH5EMPcbk/2JdP7qYr8IpBLd8GI9ByapE5B64w872l
 bhVluo9cP97XlWvOdFqtc8B+3QiH6B/gNhUHOiFXTUbHvgqf+9+BHhtti
 Jc8zb+6MR/Z9a5T5U0wGRUbVJz5CMST9fLjAtS+4RAPN6rVaWpZR9p4/a
 o8YIuLauvceGhTV8t6geRUSiAWcZAIF9K4Tnp89zaq+51qPdUFfgbsB8W
 rSW5ZzwZjNkSQUPTsPEP4AC1Lv2D1Gq8F4qlMy853w/oRqy8xhR5IoZEh
 BkU2Qn+L4FrZWp8Rvb1VK2j9o26+zaYyXXFI0lnlDNzgXAFf9m5eZLKXr Q==;
X-CSE-ConnectionGUID: a0LNk1X3QkWrydCQ3ogrHQ==
X-CSE-MsgGUID: OS2wlW0YS9mvbTf5/MHdyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5718106"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5718106"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:04:45 -0800
X-CSE-ConnectionGUID: TR6ljQ9aTl2Ffj1TNHeb1Q==
X-CSE-MsgGUID: TeA+lL00S92OQb1IIj0B3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15659153"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:04:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:04:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 11:04:43 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:04:43 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by SJ2PR11MB8469.namprd11.prod.outlook.com (2603:10b6:a03:57b::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:04:40 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 19:04:39 +0000
Message-ID: <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
Date: Tue, 8 Dec 2026 11:04:36 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
To: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
References: <179670319189.1332326.8872307673988752534@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179670319189.1332326.8872307673988752534@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR06CA0023.namprd06.prod.outlook.com
 (2603:10b6:303:2a::28) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|SJ2PR11MB8469:EE_
X-MS-Office365-Filtering-Correlation-Id: 03b1c414-f1da-4eb0-e27f-08df555e1be4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: etdHrs4qw1x/CCwAAyKCrR+T+SKa16cycnm6uekxTG1xbqDGNAPvDrFQogGYiI8zkIvvj3NQkdIK0qwnKem+CbGKzPa2uHnXsMCIWnKcSdAq30me5tGulVe3u9IA4NRZa+euQGcZN4vGZTlGS9vlrAP4y7kIgFTpmJGRcEZiqdovVviTNqM/VpXi5bIgAN7GaYC+Ns+yNLDjHUt20YUyqtZ4T4QLc12sWh7z8cOgeSaNC+VzZuhnBb1oBAPnD3c+1YS9aA0DIEFJOfGRtqwGivZYyW1e5Azr0HzC50vnXLng+l2WCBWKIQzvCCxBqExo0UbTMASQxgg3mzjIFUWWyUsmrIzGjN6rQwtWYsV9MQU9kWSN476qoHlZHClI4auXhZRIqVcmuu3FAN6vs6kLap6uPzgWjmZ6Zy8KuuoFiV6eg2rFLJhBYWOYIC4CduflUYfy43D7yRjtglYtItRY/jbtdcj/KCEEmPlQ+nCZCZQmCAUsjjEZwhPbzZu1AklKhpc9Zcgxis1nk9Oie/Jg1J42Ob5xJojkPmkco+uIF1nuUD/uLmq3MxUcLiC1ydTf/8hAlzj0zo/daaxVS3LKoRstfJSuSUrGCLHBFCzGSoCA18JejmZ4VrBxSQY98T/k
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dll3UmRlS2o2akFUb3Vadm12aUpRNzlPdW9ETTJMcktmb3ozK1JPZTlvdlRj?=
 =?utf-8?B?WTZ0QnpxVnJsSGFEakhyN2t4NUVRaWJ0ZVd3VmVpbEFpN0VrcVJvVGtjS2ZS?=
 =?utf-8?B?Y0hmc3RRejl1WDk5bkVzb3JEWUtyUDZMVWNvd04xK2ZEbzM4dWFWM1BkMHk5?=
 =?utf-8?B?UzJmWGRJQ25LTEFZRzYyWGdhTHhaaHBVY0pjbG9qbUlXczZHZHQ4YTZmZFFP?=
 =?utf-8?B?dEpTR2dnMzlpY0FOK094emtEOU9wd1MvVmNmcERsbi9PRHA3YitzN2o5aERW?=
 =?utf-8?B?MXB4ZTBlZDl3bFV0OGpxTDBsZmJmanJrOTJxRnQ1K2d5TkI4Z1BUK3VnUTlv?=
 =?utf-8?B?QnBhc2NLTENVck1xLzl6ci9tVnZVbld0eFcrSzZiODhXaUhJSXN3c1p3TU55?=
 =?utf-8?B?RnE1aktNNi9GTndZUCtKWGhLSXc0RHIvbExVVEdwRnR1Z2JrMjQ4RTdrL0cr?=
 =?utf-8?B?ZFY5d3BMd2pjK1krZDFIMDJlbFR6NysvWitlL0VoS2tzSUIwakpCcXpuYURS?=
 =?utf-8?B?L0cwNUdwMm1xL1hFNmhFdmkyVURIYWxlMFBPMnJBekZTUW85YkdOV1d2MW9w?=
 =?utf-8?B?WFo0MDNwMHpJcmNDTGFNeEptbU9zU2p3R2JGWFYxUkpGdUpKM1VXbFJ1VjdI?=
 =?utf-8?B?THBYTGdLOUpVYWRUeUNTVTNiOHppWGpLSmVTckV2QzgxTEl0RWhya0lTaGU2?=
 =?utf-8?B?ajZXdjJxZHhFQXl2b3lKZGJ2djhVaGZDb2JHc0JCRUVQdWptK0tndDR3WENR?=
 =?utf-8?B?M3ZxVDUxLzFEeGQveUlMaENnNVZhV3F5UDVlNkJ4VWk2UTZWN2tZR3VGdWxM?=
 =?utf-8?B?M3QrRElraVlIUUVOVU9lbWMrUzVrK1A1UCthV0JpREVyQStqVFRXcGF0eVNu?=
 =?utf-8?B?SFNGT3V5cXp3LzlUUldZbzVxdnVUTnlZVFkwOGRidmpGQWs5NTVhc2h6NW9F?=
 =?utf-8?B?NmkySTVuSmZNNE54QVFuMWNSKzFPVUY5aGZhSW8wNnR2Smh6SmtPMXNIeDlY?=
 =?utf-8?B?YmY1MVd0S3VwZG5la0JkL09mY3hNSHVUak1pdi9FVEdzNVBURVNMb293U0xG?=
 =?utf-8?B?Tkx0c0dBb1dHald3RGhoQTlhaDh0QktERStyZGszS2FIYWRvSXpjNWdXTlVT?=
 =?utf-8?B?VUZXT0Fqc0l4NFVaZGR6RFBtRS9DZnhBVUQ5VmVObWVYMU50Rm91Y1IyOThB?=
 =?utf-8?B?TEpyTWY2Z05qWVd5ZjE1MWhJUWdwUUxmYjZlblVzZ3p5bDBmV2xibEJCOHBU?=
 =?utf-8?B?TlZyZ2dGNmZQaERQVm80Q2w2ZTAyOEZpMXZyT00yaXBmR2tTMHNYZ2hFSUdI?=
 =?utf-8?B?NTVxVzliQkdwWU1UOUF4T0V1NGp1UTJnUDdPdG5EbzhYY2NvaHo5ZG8yak0x?=
 =?utf-8?B?NGlYdXJYV2xBN2M5OU1DUm9BczhvTUkvVHFDOWZGTEU1REpDSTB4VjhRazRr?=
 =?utf-8?B?NnpDRENoZUZSMldFVE1XK0NnOVNUS0xNcUx1aVB2L2t1ZU1YQ0xGS3hIc0Nx?=
 =?utf-8?B?Tm9tMUhTNmJpeVh5cWswQnNxcmtoamRXcWViTnBkV0MvaWdkUXMxV3N4bW8z?=
 =?utf-8?B?SllYOU9WQWxhblJ6ZlBWTGZaOGtsZFUydUUyRFEzL291ZUZMU0l1UExxbFRL?=
 =?utf-8?B?TFlPanJIdERtMU4veTljc05oQldIZFBvZWo4M0xtZEhsM2NPSzZPUUJDY01B?=
 =?utf-8?B?NzdPUjhtTG1ZZzg5NDBjYzJ0OVF4V3hQZ3Y5RWNTL01FbTEwOE5FanZYQ1ZS?=
 =?utf-8?B?aDg3WU0reGNsSlkwbS8zY2xXRmg1ZWNqeXhFNGZlRUJTM2hISWo2Tk83K3M1?=
 =?utf-8?B?bmRMcVVXcEVocmUwb2VhYWdkclZuTm9UOFV5UFZxZ01yTERWL21jdURoSGJK?=
 =?utf-8?B?QWF3OEVndHd2M3hJMlhiaktmcDRQcVVQaTVDVnN4NFlQK3kxYnBWd2tQaUQ1?=
 =?utf-8?B?YVBtNFhZSDZ5Zkd3dDdiWG5CSXFiYVVGbnBGWUhWeHFZUXFlclhXVDFUUlJX?=
 =?utf-8?B?M2dEcGgwdXRNUHIreGp3eU1LSlMwMEZZKy9jQ0h5Nld6YjBIck5FbTgreFF5?=
 =?utf-8?B?RlZQTVBOWUVCWHk2dXAxLzlxbDUvdzFkZVNhODhaMFBSWW05RndKbGg3QXln?=
 =?utf-8?B?L0ExRStENEpIVUJud091OFVnVzRwVGMzbFJSS2xWZ1BEOFpHclBDeVFlSjBV?=
 =?utf-8?B?VmQ2K2EycUxYYTBXbFk5S2lMSG52bzhWVGoyQ08wUGhxVEM3TDJzampmQU1p?=
 =?utf-8?B?WFFaWHgzS1FkMVFvZGU1amlURE5Pd2tndUF1UW95Slp5WXVuUC9xUjlTT09m?=
 =?utf-8?B?b1I3WExjaGwybmFhQnM3cUJYaDdvaHRjazFXK2pTRmZyYmYxelZXaWlkQmVG?=
 =?utf-8?Q?m57nkpU8N4ExqeJs=3D?=
X-Exchange-RoutingPolicyChecked: oaV3lKppy7jtG0bs2QLfYbrI9M3o4tw+NXg89jLoqIKBEwR04R/dAZ9iMcV1/aiHqtsA1MypJmSvg7Ko8nXuRE9erONXsFDqSI6Lvqdr82nxWZp9dRsMIlt5uu4gxZefo/fFOyVSOQtipA8CYSDhq+jyLWpEsadegz/6Je2+9rCRRsdAJS5fDjkK2hJXMBpRzT0sCr6g7Xnl4j6A9T968BWI52KHi/rjzACM4yhn7tIXRIVRcX/MbvnHvzdyI9+9LR4hdOZ/8YfcUkNyN8avmumpOVVUx7xP7Dr22+XUPhgindqbfdhHWDpBOvcGuIwG2E+NeSN1BiRl4zq3+Tuvsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03b1c414-f1da-4eb0-e27f-08df555e1be4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:04:39.5661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fvc89Gzu6Ng+9vXmoG696trJ//dhC/ZZDsS1rUZ1+vHkz9L1B9V5imN+ahL2o40LySPbDM1DnHyRhtn+I6noiYewvksw7nEb+RSC1jji2kY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8469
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 8:13 PM, Alex Guo wrote:
> ice_get_media_type() translates the PHY type reported by firmware into
> pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
> use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
> did not add them to the phy_type_high switch here, so every 200G PHY
> type falls through to ICE_MEDIA_UNKNOWN.
> 
> On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
> holds one of the 200G bits, so the media type becomes unknown. As a
> result ice_get_link_ksettings() reports PORT_OTHER without a media link
> mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
> up, so the speed and advertised modes cannot be changed.
> 
> Map the 200G PHY types the same way as their 100G counterparts: CR4 as
> DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
> AUI4 as DA or backplane depending on whether a cage is present. This is
> the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
> link speed mapping") fixed for the link speed translation.
> 
> The same commit also did not extend ice_link_mode_str_high[], which
> still ends at bit 4. ice_dump_phy_type() walks all 64 bits of
> phy_type_high and indexes that array with every set bit, so with
> ICE_DBG_PHY enabled a 200G PHY type reads past the end of the array.
> Add the names of the 200G PHY types (bits 5 to 12).
> 
> Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
> 
>      Changes in v2:
>      - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
>      - Drop Alice Michael from Cc; the address bounces.
>      - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com

Thanks for the changes.

Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

>      How it was found: by an LLM-based static analysis tool that starts from
>      existing bug fixes and looks for other code with a similar bug pattern,
>      then confirmed by reading the code. It has not been reproduced at
>      runtime. Compile-tested only (x86_64 allmodconfig); not tested on E830
>      hardware.
> 
>   drivers/net/ethernet/intel/ice/ice_common.c | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)


