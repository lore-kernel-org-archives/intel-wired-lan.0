Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384A0606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 01:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EBoJwFIg;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g55LxbDI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AF63606FF;
	Fri, 18 Dec 2026 01:04:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gKRyew_OqKNn; Fri, 18 Dec 2026 01:04:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7F88C60B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797555882;
	b=LkdJUOE+q3MyOgCWrf35LQcR8PjLsW2jGs3bq+/DyaHjSc0EqxNkcDa7vmJljC/Ewyu0
	 AaULgWAGe9ySO10z1Z7lw82Nh44MOLsYesyHSYNY4hTRNREKp/YvcF+dwtFdKncvD3RFH
	 5ruJQeMZ4+bxpYBXnQowoRmeOwy0mxgeNYIVA4r70IZ6eU0fQfcJRYOjO1i7jixgFdfAP
	 wRLASIs/+50bMH6oJUL5dCsB1KTB3pHh4mXFvypceQV5SFsZy7KfCXrkLcVpV1Q8iwiDm
	 Ce4chP2Hq/IloZITLd1pKji+3K9UkYtyUVuMbff6b05iG3GxRkMp9TI98hQGSJ/2G6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797555882;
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
	bh=vvca8zQwBezGwxss3xMEBibHCZ2jlwWJz49dzbjZtrw=;
	b=LEL2Yy4kXQlEr4zoH2OgPMsOwe7AWFwWa5R5spefUO6DB3zAddKiPuVpg6OGxw9vOy0k
	 rgqdMdjP3AP5kxqNf3eFyzaHl3jNWmKtpqgS4BSkr14nLFpcY8Edky7CDXTSYMsgCn9hb
	 yg6FcE3jCgFi96kqSlxuV6YbCche4JrcPt//Ck5VxA4KQk/Ywxcd/XFvHdAO39tRcAvqc
	 FfRBUCx2KBZYP6YkFlI3mpmrRe3qW+u1yWEvbsLzZpOLJ0t0daXgxgO+CUfWrtzmz0i/2
	 8+1fVUW04gbZk2kzAtIfQt1rABpgNVgPGG/XTl0mRePOwmkGuSZsrxWyRgLCGMCAt6g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797555882;
	bh=vvca8zQwBezGwxss3xMEBibHCZ2jlwWJz49dzbjZtrw=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EBoJwFIgiiTKQXZG+oAr5K1xWRyHolsrCEyJKwamN3kYuceZd+B3g8XDZfrrxfPh2
	 1YdDmTUNUThrCvhRsW6WnKemKznD0SEslf5F6rqnnFpQWBqp+W/3r6+VqkX9AcKZ/q
	 HVUIP/7pyDeIaR/WDqw5EAUrRRfY6cnZa5z3k3jICi23MZyPrltFZQ5oSb419t8teR
	 q41dA6n2cIrpydFfiNlWTfX8xyv69WaliieEdE6eyF+6xkGYP5K/Q/RwB+ZV+I+SDS
	 A0mZ0D84Rk/+INYiuCfOvA0QxYFKhSYVUx79rpn/gx7vrzsz7I8mcLp2FcKs7B1nMl
	 Cx/o8EZo+rqGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F88C60B56;
	Fri, 18 Dec 2026 01:04:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AD222A8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 01:04:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2817D400F8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 01:04:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lw2GbiZ1g42e for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 01:04:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2C66E400F6
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=g55LxbDI
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2C66E400F6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 01:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797555880; x=1829091880;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=vvca8zQwBezGwxss3xMEBibHCZ2jlwWJz49dzbjZtrw=;
 b=g55LxbDIFfb9EwgRxnCrSvbrU1CEYCHIKTEe6d2fZZLPwC3lfnwqOtBR
 ocoWlykEbN7F3MBH3l5gXJgY+fduwLrxQ54rYMmtdrGz1yFr1XUNc0zS6
 ljQOWQdNpczBnSCbLfImf2bGPbfhkcwsmpoyBq83PjHA5EGD1C4H/tYL9
 Hl6ZHaAh4QJZuyb1cWvZVVp5rfl+JHo1ZQVrR5E9K/g4jaU0UTkyAF2HJ
 vCmjp087TF3lq3HZLEAltZC7YZbrpxA6pLK4CXvCDWVn1sGSn9HoRZBgL
 nDqcBecMDJeFej55OOtwygcRzVXu1iqkbJNWyJXaTZU5XQHRHm6AkfOxA Q==;
X-CSE-ConnectionGUID: yJHpsHM3Q3uqcDZoIaG0bQ==
X-CSE-MsgGUID: hyLvPiOhRiGX0hJs2qunPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6770654"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6770654"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 17:04:39 -0800
X-CSE-ConnectionGUID: dnX7p7yLTOCM4YwsXpXOFg==
X-CSE-MsgGUID: 4R36Eo43Sb6HVLSQxlEsnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17975573"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 17:04:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:04:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 17:04:38 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:04:38 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by LVUPR11MB9835.namprd11.prod.outlook.com (2603:10b6:408:39d::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 01:04:36 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 01:04:36 +0000
Message-ID: <34d6763a-e51b-45f5-be59-84c787445bc6@intel.com>
Date: Thu, 17 Dec 2026 17:04:34 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 6/8] ice: E822: move ov_work to
 system_unbound_wq
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-6-b2071436060a@intel.com>
 <sashiko-outbox-276254@kernel.org>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-276254@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0339.namprd03.prod.outlook.com
 (2603:10b6:303:dc::14) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|LVUPR11MB9835:EE_
X-MS-Office365-Filtering-Correlation-Id: 3020d07b-6a8e-493c-2435-08df5ca2e22c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: NGlTrLsgz92W1chzpmTvZ89C8QkitcPtmZlLIW3uGTDgCAx+69L1sUZF9LpTuiiXE04bdA7HFWj3hRdiMf0rjcblr7ofx4xTbjJXkB6luzupm1nDI0Z1ov7Z+pKzoQ06OEeRm26m/XNTfrLIZKl1q3XwASCN491TdIXM1oOzsJO39DMfwtC1sxStZ1gCY6teYxPIMzukku7E82J6CP/uvqMjBH8pRbMvHBKb3/m8r+8XGAp5qhd1a6WITSEfl0y3iQJfzQv0MB8SoQgnEZkCCYaV/DIJ6d4J1xrvnqf5wcMVU8Xf4StpUY8Fcgd7rqsO5X4EttjDgrXpB2HNIWbkJqYwiocDoI1YEYtXqG20Ef5vnfJ7ZtqndFgFyWGEaFdEWFOfZ9CkJFFU9eevhRgwPmvKyuNlvyJmtWGWatu0CQ2YdKZR9UzNJVZgAfvZ6L+XUJ4WMT/VwGQzBphiUSmnHTvo3R8fUhwDwxG5cvJKWVdAvhuH8Od8tXKQUnDcvtLougKyS/QInC0b2AiedXBKiHdxLs9km1N6NrwjeZpsu9ctraGsXLgHBPtrE7CkCY9poA/T8e4HeamKyETFLXtrhCpJmtn3RGtTL+uo/ZoPKHDxAAViisyoJkOHfCXD2akpLN7xDnUqL0oQNuOmwlElzvJ0iZZeHtSuVU3A/BFZUWs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXNUWGJDa2xTdlZqZzJ3bDFzT1ZvRjNqVGp5Ym5GZzAzOVRwRkE4ZXUrenhO?=
 =?utf-8?B?TTNlTDNrYXp4QjVSdmpydjdiTXc0ak1uZjhkQWVQeGJ6K2g4V2VjTFpRY2Rq?=
 =?utf-8?B?bW1BNGQydUlURSttd0dMT3dhY3pZRFBLUHdhcys3Zkl5OElxRHQ3QWZ5OW1J?=
 =?utf-8?B?SGpEME11UEdvaUlXeDlJZmY4cXNtaE94RzZDT0VPeXdYeEEzWDVnUElWSXhL?=
 =?utf-8?B?cWorNGxsSHczVHZvaG1QUEpwaDA4WC9vRzNQbm1lRUtBWTk3VDV1VC84Z3E1?=
 =?utf-8?B?UnVJU3Zmck9tb0Z3bkZ6c09VaVVJZE1keTNlR1BlNDBFKytIWEVKOWkrS2k0?=
 =?utf-8?B?OHNYcU5FM1JTRjZBSGJTVnI0cWJMUGhvR0pTZ3c4WVFkcnFhZEZlWCtsVlc2?=
 =?utf-8?B?UnpHNlBXNjFkbTE5Q0pncUFyOFJya05LZFBKaFJIb1NSaTFBM1F2bWxTSUJq?=
 =?utf-8?B?bTNiK1ZmTEh4U0NXVm9ORkVtc05YU0ROcnZUSzJpL2xrcVVZenJBREdkbEd3?=
 =?utf-8?B?VGVUdFlMV21sY210Y01PTzFpNVBWZitRd0ttYzJ0YWhURFk5aDJBaXZaRWpS?=
 =?utf-8?B?cHY5ci84eVFFVm9iYlF4dllibTNSYnFyMHBJOTQ1VzJTVTlwa2NBb2RBdE8z?=
 =?utf-8?B?dDA0OSt0YjRJcmZ6bTlnQndldmJOb3R0bTVXdFJMQnhIYytTSkRlT2V3aVRn?=
 =?utf-8?B?MnJlTGVuWlZvNDU3THRBUWJRN1dRT3JvcXR3MXJrUGsvT2F4ZU9pV2JXaVJ0?=
 =?utf-8?B?RXRGNjdNdVBXSlhWOTQ2V0lpZCsyNElVcXpQbzhPL0VDOGRkazVSRzhSS0Q5?=
 =?utf-8?B?bUJaVStZcDRXcnNXYzVtTzZvemUwT0Z1QXVTb0NPRkdaT0pCMUdINkpiTm8v?=
 =?utf-8?B?RWFqK0F0bGhGbWJVaGZobzU1ZndCU2Z6d3hLbCs1QlZuMWdIWm1mQjdpYjVB?=
 =?utf-8?B?K3dseG9heWZ2ZW5qUlJmaUFRWnJUUWlqdG12Vlg4VUl2ZGdZQ2VZQnd6UkNB?=
 =?utf-8?B?U2lmZkloeDFOdkhMMUx0c2FFTzBNQThEMEJrYmFoekdieHVoQnFCWm93SENx?=
 =?utf-8?B?cjM0UHlXMzR6TWVPN3dReFJNVTFXT250WmVNcXd6MHIxeHVkL3orVGs4T0RV?=
 =?utf-8?B?dmlmaEhTMnIxSkFqZm8yTCtUZUpFdUZVcHdYS3lJQnQyZEVEeHoySHU2U3lE?=
 =?utf-8?B?My9wdTJnUGo5bzNTQ2o0MlVMUnFGcWoxYm04RndBMmF0UU1XNWt6dDkrOUs2?=
 =?utf-8?B?Nk5ENExGVzdFemNpQ2t5WVJSbE5hNEtLVGdyQ0s2cWlza3NzVVR2QXRDYWxj?=
 =?utf-8?B?SUl4eHhYazZPamkvYUNyUUo4UmN3U1Vxb1psM2ZzcWFPc3N1UHY2UmEwOWNR?=
 =?utf-8?B?M3gzL1VrRWxWZVQxT08xS2U3aU91RDZOUEN4alhLODFYdmpKNkNQOU5lTkNK?=
 =?utf-8?B?T01tTGx0b3ZsUGRHQ1FPcjgydkJxMzU3VEEzWHVDbkgvZ2lEM2hGREtva295?=
 =?utf-8?B?c0h6UXJYYU5CRWNINm40STk4VjlMeGFjbUo0VW9MNkRLV0hBTm1VanVwMzBB?=
 =?utf-8?B?emNJaUJ1TkVvbmFRU2JML3ZvcXhTU2VFY0NReWdadVZrZ3NFUWZLbnpGNjNE?=
 =?utf-8?B?VllqejZ0TTZCOUpzMnJRYy83Rjh3MFp3bWRraHpud3dtZjdVQm53VWgvWHRp?=
 =?utf-8?B?UEpwcjM2KzRWK09TeW9tM3hwazRiaWh1Qzd3Kys0S2NDUTR2TXpoaURRVDZq?=
 =?utf-8?B?WHhzaGcweG5aQXl0TEJLVTBHa3M3VEErMlJHUzhjMGlHT3NiaVBQdnRYZ2xk?=
 =?utf-8?B?c0NMZENGNDdjT3VGZUNuODQvR1hGSi93VktIWHVUQTRrSnc5SWpvY3ZqQlg2?=
 =?utf-8?B?dTlMTytyZGp0ZUlMa1BFL2lSWHBZNE9XRHBRMHNQTTRjaUg4U2ZyKzI4RXNk?=
 =?utf-8?B?ekVVWk5wbFRhYWpCTTBoWG05R09zanpERnZjUDBJWG1yWGczem43ZUF3Ri9M?=
 =?utf-8?B?MVN0ZXY4MFF4OEQzRldYdXdCZS91VVhZSlN4UVErcHVaZjVYTm5TQlV4VUg5?=
 =?utf-8?B?bGdrVGZjeDFZM1hsamRUN1pGT0NMQmlvVkdUK1F2eFNjQU9rL2hFdy9aQy9M?=
 =?utf-8?B?SzdLZ0ZRWDFTNStzaWVGOW8vMUZSMTN4U3R4UG5nemZTTTZudHZDRHFYUWtp?=
 =?utf-8?B?SlpoVGRHZWcraVN6ZW1LV0t3QkorQTN2Nm1VMS9zamVzb1ZWSTlQSmlMV2xm?=
 =?utf-8?B?ZE1FYTh4Wi9XNnVvTlhnNWZGY09pSGlwdTVIZGVKckJqdjdVNDc4Tys3V2l2?=
 =?utf-8?B?cVNiK2NlbkhvaGgyTjBiT1h4VDhCU1B1MzMzU0tKbW1XZm9GQWVHUT09?=
X-Exchange-RoutingPolicyChecked: nYNVsmVAo2Na3JsEaWqwv2KMkyc+q0uFWzbw3AvklAHsS4BoAo3nob3lKYkLHrCiZ3A4eMnHorHx7xTrfVEE2Kb8hJyhIP8Ocz84fFYMfoDzVr8KaB7Y3JdkYydAvmbWXQoVPeE02WPSNhBPxm1FZ9WaT6KpM7Feq+BZEp0zN4xmR/jxaTLXPeRIZ5r/YcSeigQ+OOYmsYx6AChGtL6ChNSpGxOMiVkJtijPEiARaNz5mkobGX/b0EWZ6YQo9cAE/VpLYDWc77+kAokpxoAo2j9h4kp4jcgWQJi4S1t4NRaPSAsJk4yrLB9uDwBRu9iw4SvnNkv9iuAH/mfyp90jGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3020d07b-6a8e-493c-2435-08df5ca2e22c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:04:36.0115 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yWHfkTEQTVK+nfW4yVfqAm4yushpEJv08aYC6Pr4m0sjSxa1pjMEb4uXoAlFL0ehLl7Lmy8/9BK3+9NxGBjkIP/98l5uJhkk7ojuhLUqx7U=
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 1:32 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ice: commit message contradicts diff on ov_work workqueue name
> --
> 
> commit 35743a20cb086d4cd8d96e1085533c84f1a8c055
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: E822: move ov_work to system_unbound_wq
> 
> This commit converts the E822 PTP offset validation work item ov_work from a
> kthread_delayed_work on the PF kworker thread to a standard delayed_work
> queued on system_dfl_wq.
> 
>> ice: E822: move ov_work to system_unbound_wq
> 
> [ ... ]
> 
>> the E822-specific ov_work thread into a standard delayed_work. Queue it on
>> the system_dlf_wq, since the task is short and just needs to check and
> 
> [Severity: Low]
> Both the subject and commit body disagree with the diff on the workqueue
> name: the subject names the deprecated system_unbound_wq, and the body
> misspells system_dfl_wq as system_dlf_wq.  The code in
> ice_ptp_wait_for_offsets() and ice_ptp_port_phy_restart() queues ov_work on
> system_dfl_wq, so both should say system_dfl_wq.
> 

Ya, I realized unbound_wq was being deprecated, and I forgot to fix the
title. Will fix.
