Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82639606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 22:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yK14DWMX;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ECGBkCTP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FC1440C51;
	Fri, 11 Dec 2026 22:19:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11zwGp-rvCHi; Fri, 11 Dec 2026 22:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 919B040BB6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797027597;
	b=qJZqspSznllAUzwhCZYghzlHmnjVJAqgiWdHf13WX0vN7J5AtWI7/ZmsPQ78u9ydmcAt
	 LAgL+6giZ0nZLlflC2bXaSXCWleIsQs8xN5UgA2ZpX6Car3cA56g7/MwkUsfOyQ9ADMng
	 NTqCJ4k1/oo+tLxYBWTIUtzkBIqyzWhd5oHllTzTPblJ0u7RRpaYkTPq9OjqFGhQL81ud
	 2kmJH5XMPafKt6DGzdfnDS3pF1ohZHLgUQIG4MzGiPISk+Mo4cToczTzURAC0x+xUYKBh
	 sIAmSTyHvUteKgPEQ3pdd4Wd7/cZ6zLyVjeDR+Dt5OPOIRRuIcuecLcrEfEv9Riva5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797027597;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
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
	bh=UyB5ahbGtnc6iyV3Nwyvd4Gq3Anfb0PsrphXKcwEdYc=;
	b=ZPu7RP1mZRQkL6f0Vq2nfpRq8OuLozsnrgW/kbTXd04RsQnKB+I/tInkchNSs4TocM7k
	 TzFrzJVVOHL3rLuOXabTWPAYvCAVmoVRsgcoyI415qHLQcx9jsHHFZJblmOel5hOVzaWJ
	 06wM7R3BN6tBhlb6ZlSijFFbTkk62IBdaMV4SNyy+BkkdlkV728vsDh/MoREecxI5ZnDg
	 7CjhT/h/ceFlE81JOwWyjvSxFKiZXwoe4ZZ+NQk0YVRrDi07T36xvAORDtgLDytBxPO+B
	 dm3quVaBmEXJ3oSLpyDV6b3OCXrHgzU0dZjrxsHwlzAGWIGDG0pUe7OhOqP0qllYDgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797027597;
	bh=UyB5ahbGtnc6iyV3Nwyvd4Gq3Anfb0PsrphXKcwEdYc=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yK14DWMXDgv8UpLpW2+RkjuEZrfdUJamcJzqGW8yKlQ1AhUb7Se+nNPt5PfK26x4C
	 CsI7OoT3uESrBmTxg+BEcH55FxpCez8Ta53fs47oR6VLQr8sKfVmdc6Af2bsavXZhC
	 NXpBSo/xvu+sngFeoR3jo98Ul6KjMe59ydwGfg9oH6eld8A5rI2wgUb3KSJ00aPIk8
	 OeAUAk5iIzH/IDTTqdMCxSdf4ka5jwuldc38zp6sZOoObtknytiF+V1ARMJHLvDB+8
	 Pf3PaXSW7ZcFkNT72SIi8WQwxcGk1GtFCOv4X+BSru0/7XJ8bvHOUAYc5omqEKRvuT
	 74VrzcEQB7MGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 919B040BB6;
	Fri, 11 Dec 2026 22:19:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C9683F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:19:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AFE7360A6F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:19:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 02AsPt519hh4 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 22:19:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC72260B34
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.5
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 11 Dec 2026 22:19:54 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ECGBkCTP
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.5;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC72260B34
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797027595; x=1828563595;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ZkvEI+DB6/EIX4na/tlL5mhIJMDmo6jfVdLmYXsYkUQ=;
 b=ECGBkCTPxghCYHIV6Zknm9XaxYojtPTTTStl5Br9Qd0WO8dPX1AG7ZCc
 Wzc7MGPThdKFCLWnQdjbJ5NfpyKZEjLaTu5Mn++LzXKKbiAKRIGglm/dy
 p9tXOzQ0pgIKwHnnLfc4nmy1RlTSv2aZyrPid6hP5QCPTOajKFazSjiwF
 GkjMCzj02bbu+JEf5T6zStzuZizKuz93t/cImocF+zYN1xX/qMYCGDmOw
 +JE98pM5hnnbom2/gpQk+HIzYhEtYV5D23k/796+a+92Asp9TQfieU2WR
 /yGmOZ+BYvfXkfuLebwSldyQIwazUkQMg2OBo1eZ+ejd8OSw/H2Fi5eXI g==;
X-CSE-ConnectionGUID: bvfLNWs/R+KBUfmddTFsEg==
X-CSE-MsgGUID: D07sIbgATKiCrS8/N3upMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="463302"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="463302"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:18:51 -0800
X-CSE-ConnectionGUID: B6BRjeorTyKO8mSPTyQU6A==
X-CSE-MsgGUID: zhlPRPg8Rz2iKA0Ox65H2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7491834"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:18:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:18:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:18:50 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.62) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:18:49 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB6860.namprd11.prod.outlook.com (2603:10b6:510:200::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:18:45 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:18:44 +0000
Message-ID: <562ff83f-926d-4c19-83a2-cb508ece08fd@intel.com>
Date: Fri, 11 Dec 2026 14:18:41 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 0/7] ice: PTP: cleanup locking
To: Jacob Keller <jacob.e.keller@intel.com>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>, Sergey Temerkhanov
 <sergey.temerkhanov@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Przemyslaw Korba
 <przemyslaw.korba@intel.com>, Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Maciej Machnikowski
 <maciej.machnikowski@intel.com>
References: <20261201235753.553929-1-jacob.e.keller@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261201235753.553929-1-jacob.e.keller@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0352.namprd04.prod.outlook.com
 (2603:10b6:303:8a::27) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB6860:EE_
X-MS-Office365-Filtering-Correlation-Id: 6580900f-2100-4ffc-a1fe-08df57d4b7d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|261022113327099003|261021121427099003|261022075727099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: XnnmrUJbJ5WZiQZx+n0Rl0LOAxuTngwTlxT3anwYTkHXyAXdR6CpKu00ewpCPXbFokjV8JGbNQJnqzV2lQPx4oDv6eXgOjl2GXdQPprzoT8gAC6hdq99BPWImhwY7hCjBtFzxthBgahkH0J1Xd9XzF91S2u0nJ28+4z2DSToowpwbbquAD96WmoMXFc7a6eZLgNf9u6oZXGfl8p5ND49pPSxEbjuEYu6fiQRmh3CQmtKeO/dlWMXYRUepwAaho8W6G96TwFlIzLF1yw36cGCrmwG36snu+ygibkHQ109lt0tikgJ2FN6IZXX8HhPFTOimoApI+K9O9bkFIfsTQenJcx73WDjCxAjBdxonSzAka+4tn7RuedVXUQuqFyU+y4jpp+i4DnMgb3i0xjk0kh3RWai6F/FfA+mgyz4OBV0QegNNjmua4GWeg/k1vYnDTEl4xCf06jVSR/3FNzsDFMWyqcE5vnaCpX1JFRJep/brBzgzkMA6YJSoF472EDKQNy+RlgtNNgixuWVCptz2RrXqo36RV1XhhjmMznhcEQkY7B0X2zH4c1r1Yt5NIkFRGnjWKNXuKQcQCI9zt5rbvMglUy21ATHb9oW5IULNJZ2aFwJeVFVBCbBa4QcmBPsguNc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022113327099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cjdzNkxWSDJwRVhZWVQ2Q2Q3T1RCNnA5TUtUTEpoMlFlUE1LNHV4dGFnaDBK?=
 =?utf-8?B?WHJEZHRvUnZreUxXWVNmekp1cE9xWTV6QWlkeWVnSGs5aURvMUVhZHlmYlBj?=
 =?utf-8?B?a1Bpc3Q5dHdPUGVtM1lSNmc3TUY1ZE9FdkI3dHROR1l1MUZ4VGJ0U01xTGhL?=
 =?utf-8?B?UXFWdXdyUE5sSmhJWWtkOFNPUlNBVDRxMDVDdWhBRmwvMlI4M2EyYkZlSFc2?=
 =?utf-8?B?SGNyUlpRTXB6YngyNmpPK2U3ZUN5MU5zN2RXaElYZU4vUW8wbW16ckV6SWd2?=
 =?utf-8?B?akFLYm1mWEwrUmt3MkNnSDZ3bUd3ZkYrTmJqckdQajZvMURYMmxHaVFKdHZy?=
 =?utf-8?B?TnQxUlZwekQvQkJPcDVjc3hlc3g3VlZVS0JzYmRaV2xhR041WEpaR1FwNFV1?=
 =?utf-8?B?eEdvVHVpL1c2emxnTDBMalN1R0liMU9wNVJtYXVkQzFRR0V6bkNwMk9WV0JI?=
 =?utf-8?B?OExEZHBObTJibUNpYVRYQ3p6ZFhacGY0R2VzUzRHRFJaNVJIN0oxN04wWEFm?=
 =?utf-8?B?K20zVS8zMHR0cEVzRktqb3FDbThEMnUzOWpDeXI3ZDNZOHM4bkJMUW82VmRa?=
 =?utf-8?B?b1BJeE15UGYyTUNVZHF4Mm1LK3p5aDNCSHh0bVRqRXRaYjl6d3o0OW9kbGpS?=
 =?utf-8?B?d3lHdG9iUUUveVlxRGZveU5nRWYwcWxMNGN4WHFVdzk0c2pxTVdNRFBRcjha?=
 =?utf-8?B?TlJoWTBXK3d0UUlZMFpENkNwVVdzT1N0encxU085YU1RVllMTE1CSUpHTjZ2?=
 =?utf-8?B?SGRKR2xzSGdnN1hUTmZXOUFocWcyS1pGdDR0clRIVHNNcFpLYnR2UHIweWJz?=
 =?utf-8?B?NFlkelg2Uk8rM3lOSjBtRHNnZWhycW1SQU5lcWN2Qko4anZjMTFsMnlnaEd3?=
 =?utf-8?B?R2JoWHB2WjNVWVViblNLZlIranJwZHdQSXlTd2daWUY1TFFzQ2R1ZjFWc3RN?=
 =?utf-8?B?Z20vSERHSHlzUEJYUjNtYVVmQTMxbFBHUkNWYjV6bjV6RTNQeERvYnVMQzZu?=
 =?utf-8?B?Tk9GTEpkalV1NG5tbDEydFZkM0N2S3VVMWkwcXQ1UzJWcEtFWmxKajVqNjZR?=
 =?utf-8?B?dHl4Zk12ZmNBR2F2LzJ4V0NpOVc5cG5GSEthZmh5Y1VUbDlyK2ZuVHM3bzN2?=
 =?utf-8?B?NlpQaGw2bDhsZDRqcnRuN0d4ZVc3Zm5CQUx4dm1TL1UxYVVlSkZpL2t2aEVr?=
 =?utf-8?B?bndVd29JT09CNzRKZkl1NEZ0Zm9BcGEzZDlMdkZLK29QdGIzQXlDbkF3ODRh?=
 =?utf-8?B?dmhjNGZseExDcUg5dTczOWtxYlJPK0VHMEpFSk1wNzFuTUljb21XcXRpczM1?=
 =?utf-8?B?cEt2cTljQ09PU0RsQmhxVFJ6M0RLTHRmNk02OG1md1BtT2VmT1lzRGlWbHU2?=
 =?utf-8?B?ZlVYZ3FUOC9OMW1sOUNzbGoyQUFiRFdTSTV0WlBrVkc5Smk4L08vV2tvNVcv?=
 =?utf-8?B?UUZlbVFXM2lSREFySWlrVGYwNTVlaEF5V21UWjd4S0hyRGttdE9SMHh4T1c5?=
 =?utf-8?B?N0UxNk1iOG9pVDhhQ21iNmg4cElGYkxzQXBXT2d6N0JXNXdrNDN2T0VvMTJr?=
 =?utf-8?B?QjNaK1R0UmJXM25oUHZuN2lvMmhoZ2hzWHc1bkExUEp2aXFrTkdyR3NjRlVM?=
 =?utf-8?B?bUhaSnhFUUlyODYxY2ZQVGU2NDNOY05aektjYUQ0bTR2c2pXK1hFL3BPejZO?=
 =?utf-8?B?SC80cFdRd0FXcE5QMlpGWWd5UXFSMUs3T1lMeGxVYk9KMGUzYzdRbi9RL3RO?=
 =?utf-8?B?Z0wra3lWNVhxVk1VRG54b1d4YjYwTjdWelh2R0lRNWRNY2F5ZVBURGZ5YTJ6?=
 =?utf-8?B?QjFhKzZYU1hpMjVEaGRaRm5DdzAwbUw3Tnc1SWpsVDUxY1pkUVNyT3RyZld1?=
 =?utf-8?B?YjBUemNMUG9STjhYZEh1cFdNbWZCdEpSb1haMmNkblhlN2FOYW8wZ2dxaTZS?=
 =?utf-8?B?NmMzMlk1MHpsTXRjbnBoanExbzF4bXhJRy82UTRrUUFCeHZmTHp1UXRFUkhP?=
 =?utf-8?B?NElqaDVBMUZ3VysxYklBRnJ0N0tTRm0xc0hENTN2dGkzenNFVHBOZExkSUlF?=
 =?utf-8?B?UjQwVXJPK1Fvb1ZHMlRVWE9OQk1WbGswZ1Nld1pGcVQyeU5HTkVHS3FjbnZB?=
 =?utf-8?B?R0Foby91UFdMMFR3QzEzYnVxQkRQbDN1NXlUMm9ONUtkOG8wZFVuUWxiRXlZ?=
 =?utf-8?B?ZDFhZS9IWWp2Y29GNGl3Y2x2em5USk1yQjJoQTdnaU1raG16UDRmOXU2SUg1?=
 =?utf-8?B?ZkJFMFBtSHVRR2ZJV1VXR3o2a1ZNdjJJS3ZNaWhzeFJtV3JWazB4aUxmZTRy?=
 =?utf-8?B?OTEvS0VuY3BQTTJEL3ZCbHloU0lSbm95dHRxVStXWXZrTitGbjhRQT09?=
X-Exchange-RoutingPolicyChecked: nHsFO9uZXGJYfUDh05ooiYKJSZHNFkVnox08twG4W1acWunXXJCxST1Xg1aYn9a7rRc/FpjD+u18Eed9s5jgTQ8C3zgAMFKQM+TbjqM99d5k+YqWuwcKIPhrJAg/Va3Rkftn2kXrci8XZD5DNF2q2i1TzmYaniVFgyP0FhP1Wc+kBi1nNXn/psYYl0TC7qwFYDORm9V+6fJTEgp0N8nOIhzR7MT7uj+CBSwR/1j//wbyfgt+XWvnIgDfZAvWdWpv39skENBeb1KeV3gCZc1ZwNr9eSwaP4DTGDLh7XGjmafzyPpJq7BRDO1rsQz3wmkKy5xqM1ZwEsR+Fv0t/OYHxw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6580900f-2100-4ffc-a1fe-08df57d4b7d1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:18:44.3305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lxXCNRxWuFnbitUyuWVrWopXrWbyhQI3DWxwgxp5B94jccCJA65WX2DQUOLUT/20b96t/Z5kvdKw+4aEWVVyR9vtb2j8A6WryLcqgBk91Nk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6860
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



On 12/1/2026 3:57 PM, Jacob Keller wrote:
> This "series" is an attempt at cleaning up the PTP locking within the ice
> driver after seeing a number of upcoming fixes introducing multiple new
> mutexes, rwsem, and other locking primitives.
> 
> Only the first patch is "real" and intended to be applied. It conflicts with
> work on the dev-queue including the following patches/series:
> 
> - ice: fix PHY port restart serialization
>    https://patchwork.kernel.org/project/intel-wired-lan/patch/20260925-jk-e825c-timestamp-processing-logic-fixes-srcu-v3-3-6532598e8da8@intel.com/
> - ice: Protect the control PF pointer with RCU and a rwsem
>    https://patchwork.kernel.org/project/intel-wired-lan/list/?series=1184548
> - ice: store cached PHC time in ice_adapter
>    https://patchwork.kernel.org/project/intel-wired-lan/list/?series=1215534
...

> The following squash! patches are intended as hints to the authors of the
> other work (mostly myself and Sergey) on what needs to be done to the
> relevant patch to align with this goal. In particular this has the most
> conflict with the RCU work from Sergey, as I propose that we should switch
> to sleepable RCU (reusing the already existing SRCU context that was made
> for the port list), as this can guarantee lifetime of the ctrl_pf for
> sleepable users instead of needing the rwsem.
> 
> After discussion with Tony, I believe he will eject the series that conflict
> from the dev-queue, and we'll need to resend new versions with the relevant
> squashed fixes included. I am working on a respin of the timecounter work
> that is based on just this and the recent net fixes, with the hope that we
> can send it to next soon. Ideally that series will include this patch so
> that we avoid the introduction then removal of the PHC lock.

I've applied patch 1 to the tree and dropped the conflicting series. 
Please incorporate the squash! patches or rework the patches based on 
the current tree and resubmit.

Thanks,
Tony
