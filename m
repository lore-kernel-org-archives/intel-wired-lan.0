Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8498E606A331
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 22:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PgvcqWKH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IigRpEcV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61AF08221B;
	Fri, 18 Dec 2026 22:03:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wa_qF_bUMxL5; Fri, 18 Dec 2026 22:03:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9413C821FB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631393;
	b=MjdtBaV2v5TJDQ+RQgbaTkANZsRmsoO1WX6KBEpJ3IHICPuL6JNAI1W+WXdNc5f9zWjW
	 VcZsMXpoSyu4S9cUGaz/ngNjgR06U2OCQnaXPV164SYMSoMb2EOq0YP9wvYAEYI/juioV
	 VrqO2MLyL3SoOE0HbFlXPcpGM09iTaX3aL7BOarmMMj9oVmad+s4zIEyNnIW4uyItciYB
	 AzF2ocmo5NpXk1PhJpXT4d5X66FayN/FLID/55jR2HslwnzU87aDyKrsGS4ubIwbEl243
	 +P4aRfUXHdXnHt2GZNcQNEreVtw/zu8wxxJwGz/ovRvY9yCn3LsrPzM9UltE27fFjGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631393;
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
	bh=yZMXZwnRWb1jYuiZY3Av071fVEy1eJNB+i+GRPQDuaU=;
	b=RZoCcpAuSy6kxppeFr6W/QQ0QLCNjTkkOv0TqLmE2YwGb2YsEsfpVMQIdzmJC1Q+ZIyH
	 E++fsMClqsoaAW3CMRVZoiz4dFTZvI3FgSdeAMcdzC1gUpu+bYtCFFbuE5GZsyCz3LtdM
	 bpoYHBB6MOUyIMlAT29OA7tH4akER6k1ExVQcp5MBKw66jjnuPXNslrqo5QiwGngFu4jy
	 kNEMk9U0ZNWFl1ENutGTXPkkJwKC4draGI08tmM8jrgFzEaIssJGlRA3AP3HPiUlfkthl
	 lFKm7suw7T9WIZhAONkds0ZyRhkvczBPOA71SH1WZsgtNfjptwm9rrVwPT+NKpBifdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797631393;
	bh=yZMXZwnRWb1jYuiZY3Av071fVEy1eJNB+i+GRPQDuaU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PgvcqWKH1LKHn4/feuM2xiodMQYblOqHEUT0WQYuOI2CCHzBFExrDX60NDBJ8Fwka
	 +9Pyaih7DgMRRUSgFIkzKW7VVeFoIvOlPQJpzO6gRhbynzEooAjW5InaMZBX/HQ++M
	 /ypxomgeaigqKgR8S/Fso31yT92I5BO0WAdZGYHROHPMjHP5HZw7VPEUr8Zfmmjc8Y
	 BmXPNt/x03wRLc68K/b1fL9GaXIRvkGrRyKfoV0g1VWGxkHqx/sMbU03cOiZ3erpwE
	 roUKTSqSSCd/XfzrTpagPtbMN+gj8DseSB6L8ciANoXnF+0ckXEZna1odkH63s7l8F
	 5JD4SGhJ3DEbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9413C821FB;
	Fri, 18 Dec 2026 22:03:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D2E4311
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 22:03:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9ADB76100E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 22:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WHlcG_8V5oCn for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 22:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F302060AC8
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=IigRpEcV
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F302060AC8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 22:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797631391; x=1829167391;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yZMXZwnRWb1jYuiZY3Av071fVEy1eJNB+i+GRPQDuaU=;
 b=IigRpEcVgbsOQKj5RJOHho3C9X4/PlI71P4Fr/IrcEHoOvoEyZtlRJ5X
 zn11DWTYc2PoqGq1C39OL6RbdCx7QJo/6iM2X0ph/x8cBd+EO/OBqz9pJ
 qYVh1sNlJpy095A+B0TR1jWUWTHvvx/v4BO7XRklnaw9bX8RmuJILTX6p
 5wTKmmbva6SU9XBmllKJoLpf5wN07qnafj/s+IazEUEuOytEYiGi/hl/g
 JT8kZkiZyUaCB72lzkDUGqxe7ZRRW3/ElSVqDavcsS1BZN9FAuggV+4+L
 jeOf5gaFP9vneqrOkwFvs6tRaKJVfmn9VSk48QtcrwH5Y5VMAWc6jHDwZ A==;
X-CSE-ConnectionGUID: 7WTzQOHxT16E4EQXleL4vg==
X-CSE-MsgGUID: y+4r+F64RnKty3rqnY95IQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6810557"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6810557"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:03:10 -0800
X-CSE-ConnectionGUID: 8GVNHpsiSmGHPi7hrU7D6w==
X-CSE-MsgGUID: ihVhZ6RhR4+Dz0EaUlag3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="19840028"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:03:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:03:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:03:09 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:03:09 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by CH9PR11MB9903.namprd11.prod.outlook.com (2603:10b6:610:341::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 22:03:01 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:03:01 +0000
Message-ID: <8d066969-599b-4ede-b195-0615b833691d@intel.com>
Date: Fri, 18 Dec 2026 14:02:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
To: Jakub Kicinski <kuba@kernel.org>
CC: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <179670319189.1332326.8872307673988752534@gmail.com>
 <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
 <20261218114849.7e7887f8@kernel.org>
 <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
 <20261218131717.198a0fe3@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261218131717.198a0fe3@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0372.namprd04.prod.outlook.com
 (2603:10b6:303:81::17) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|CH9PR11MB9903:EE_
X-MS-Office365-Filtering-Correlation-Id: 650df769-4040-475d-28c4-08df5d52aec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|10067099003|261026121527099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: M7tzG8Jakdn5nP6xPO1/uarn+x/1lY7n/IuH93zanOstZIdPre/rF1l5/BgekVPURzztJZg7M1GDe5TRRx73DZco4+30VZ7hsrKNO5QfytKJ0kUnksQ7cLzPbvQEZ0tcCn5v51MVBZkOna3p9qUHVPO598cFfIG2LsrOHwNi6PnaRi8JBJRNka49E4RsGPUBat2qjJ5G4lM3i/HvsOsu2xTS7PJ/epmy3jz0Gl0zITNCBhiggTHo2FAGidLKC3n4igJcR2YU/pqUfxyxzqURPDteMGqS72sBK+oUX4WfbFISdrsKa4ncJTGX++iGSO/rLZvSTCpS4qAzJQfUiPk7wVBW6DGrR4G6EPnPTHtLVCj7MgDXzUSIM5g0TVH6KAwNhTvd4jIleuoQwCPJx2guKMJcF7Y5ep7iJ6rdKjw0ZDJmfFmampbfif3cjWCalBoNWnqYcBryn+mpRyyoDcO85ST0RHfvp9mw5TZpoOJaDdJJeStn9TZ9TcJ8CBU2CnrwVZF3mcih96NLEgj3fKm09ek64dgPIQP02V73y+wb/pXlXNDQypNEla0jQssvF7HQ1giumqvA3prZ9CdKxIgxqE2mpK2Mh6+G+AyX3YS5jVs2eZuYC39O/Lym7h9woV/R2Y9AltQK9Ujz8pOaY8ubif4Dog8r/U4Zwrc9zRxdOQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VllybDliWVhQMjhlc0d6OE9DM1E5a0RrRHpjSkdEd1B4eDhwaGdMUytWNnF2?=
 =?utf-8?B?dkhGcGpYMm4zZHppank1cXJCRC9WL01oRHN0eGd5b0hHOW9GTjJOVlI2bVFq?=
 =?utf-8?B?TXF0aEtQMlZ4emxaMXo0MHdrVTBycC9RNURMa2d2QjlLSVkzcnM4aVc3blpP?=
 =?utf-8?B?eGp0RitBSTdKYWgzSVgwcmVrWGRhSjl2RWFFMlk3YTEvRnhzNlgyTGVWQTNO?=
 =?utf-8?B?MXB4aTk4aHFMS2E0NExNY0xXK0IreUpQWlQ4cTRNWjNCeFdSQlFRekJ2OU5Q?=
 =?utf-8?B?VHRGcGQ5NlVINjU5YXo0Y2c3aDJxQ3dyTlMxbWdwWGMrQ0wrN0xoSmhvVjBa?=
 =?utf-8?B?ejVoRXhubDNPdkI2ZmFaZi9aTnNsVVE5WDltcjVTVjUvWGQycHdVaWFKYmdO?=
 =?utf-8?B?QjFmMmtTUW44QjhvSWpMSndWbzl6a0FXVE1HMXJEZUUyVFEyS20zcjVPZEky?=
 =?utf-8?B?NmhMaXl3c3VUNEhMRkpvbFRYZVdndERsbHgzaWZneWM1NEVwYXJFUkt6VG81?=
 =?utf-8?B?d0ltaGc2R3N0VEFZSmUrdVZocFlURkpQU2Y0NnRoSitxWkttTktBcStMWEsv?=
 =?utf-8?B?TUJSNm1NRUgyTlR3VldUKzNYcGFYN3Z2YWNBUmlrdmtJNjJGOXM3N1hjYnNK?=
 =?utf-8?B?NnJnYWtwR0ZQYlA2dExHK0lvVW4rV1l0WGNxQ1Z2SnRRdG5xV2lmbmpQVXQv?=
 =?utf-8?B?UTNnS3NneTRMMjNiRjJvbE9GSlUzbDd4a0g5NitoVVkxTmhGSjZPaWFOaXBl?=
 =?utf-8?B?SVVCMG91UHp1VEpXalE3T2VjUGx2ZHZ5Qm5Id3ZsYVdQcm9SZURFTlppV3Z2?=
 =?utf-8?B?Qnd3QzNuYVlTZDZUelVSRUhYQ2thWGlybG5md0ZoN3RjM0RHOE43N2xycXRB?=
 =?utf-8?B?YnhHYmc3MFE0LzdSb0tNeWdXOTNQdkd6UmVRMWlvck1WeXBlYjhUc3d6ZmNq?=
 =?utf-8?B?OHNoWm9zaFJidWVGQkFWYUNhUm91cHUyajNXZG5DNFZtSWwrOXBHeHBrcFNn?=
 =?utf-8?B?ZTdGM2dvWDQxeHFsMkRQZW1oVDJlWlhQK3l2enJQajBCL1Frc2ZaODZ4endz?=
 =?utf-8?B?YUs2RUdSMmhXZUlLWFJRWmFaVUY2YXd6aVZLWUxoWlhENzJ6R3QvanNGSnRD?=
 =?utf-8?B?SGsrNGNvWGROZ2N6Zng4ZWdHdjBPSWZJV1FhQzNJemFvcVpOVEFpdXd0QUJh?=
 =?utf-8?B?SXhqUitUTnpiWFlmZjIzcTNmY2g3VTA0OHZCa3h3R1FYQjRBbTlZYlUyR3FZ?=
 =?utf-8?B?eU5NMTBDZEV1OEVaaUVTNTV3bDBRbkFLN01OZDN3bFZFK2M4ZHB5cjJaTGFq?=
 =?utf-8?B?TmhKemlkZWF6NlBNcDJKamRCV1JONXNaRlV5dm1aazJTQzE1WCs3T2xEUTNy?=
 =?utf-8?B?aWtmMlI0LzZCTkxFZXRzVUpFVkpqbWRoZnkxODJwaW1JWUhnZ29vbkRRRERX?=
 =?utf-8?B?Ly95MlBnTFBwVzFRbTZKdk1IMVp1TmxjL2JxLzN1QjZpMldET1crZ1FwMWVC?=
 =?utf-8?B?NS9IRVBRSWRtQlhTMmV2S0Zmb0pHMHMyTm92YVZKMTVWOVNxSXNiNEx2RXRP?=
 =?utf-8?B?Q0t2b05TSDRUMWR4d1J1KzcrT3k1Tk50RS9CRmYwbE1UK1lXblRXZ2FGdTY3?=
 =?utf-8?B?MDJEOFo3QmxUYVFidTJscG95S3EydUFqREZaVmdJVmdacDMzaFlhSmtlQ0h1?=
 =?utf-8?B?MUNEaVVzSzl4ckxXVHRUcFllT1Y5K2VrTGxSdmVkMm43QlRxang1VVdzWXNV?=
 =?utf-8?B?YWc1WTRrZ0R2RWlXTTBSWGYwT1JWb0lzSi9zNFlVZGdKa3gyd04vcG5xRG1P?=
 =?utf-8?B?SGlES0pwcmVTZFRmYmlOYitrVTVyTlFWNm1mb2V1dWhER0hRazhrUHlkQ2FU?=
 =?utf-8?B?RXV0b0tSV1drekVJSmVKb2NJanBxUWRuMzBjcmN4UDh5NEtES3lvUHdmZDIz?=
 =?utf-8?B?bktGYk5PMzlFcWcyeGFYSHlsb2l4R3djT0FQcjlzdzdkQis0dzliN3BSbHJm?=
 =?utf-8?B?RWgrTnVjOGRnYlpXbVJVRjlvSXJTeGF4dWVIOFJYVUJFcCs1YlJVM2I4SCsz?=
 =?utf-8?B?ZTlCaTN2ODZKQ1JPa3ZZRi83eW9RbzczZ2pIM3NGQTFCMXB3U0ZuUHZGR2dz?=
 =?utf-8?B?TFZNL2RwV2xTcDFlVE1nY1BrTWlaOUxsK0pCc3I4ZXlHNUJFN3JGR2phOVVo?=
 =?utf-8?B?eUpKQWxwTHZUZHNZdm40S2l3VHJLUzArUURSakM2T2hGdXBHZ0FXQXZDMnIy?=
 =?utf-8?B?Uk9ObzlyNTBBcXZ4T1A2NzBYQnU4ZDB1WmkxY2U2aTNFUXJJWS9RTFI2b3BQ?=
 =?utf-8?B?WXorM1UvZHo0VDFaSjRzQkJXaGs1b3pZK1Y1VFQ4Q2xHdTZob2NLZz09?=
X-Exchange-RoutingPolicyChecked: hxQJTIc4pxwBsJvjnj4yFHOFz9tJvACtw6AyJmVqZ+JimH/Vm13cGNhYx7yCAYTMLinUTBjT01bAOTyefcvnRsC/J/IADaiOBTjLnNqMRxGdBvYFOh4xuLFeRouZoRkE3SC8fD+ASpOpBVIeJmDv6GhhriYisgwWF+t6yEJhMha3CaqEmG2g86fGyudRv6Afc05zO0prIu+HKzoGRXuRD0yH9T9g54JFIcO4H5HDBMi6W21pHH7MVy622WEaWc0VGSDdRy5DpllC4P2+fwqpQuV5fsngqKDMRGhYD5ApMrcsMcOnxcPNFRnXiw3bFElCPlePFIibbd7hyRYsm1dqhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 650df769-4040-475d-28c4-08df5d52aec2
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:03:01.2988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /wZbVgGj0OTBLaANldbgDka6Hw3X1xityO57XojxBBzv9X+cTmwURjn1KNMCoDMY5Uvy3QZ46+Paj2vZYzB8FuLprVCIBXpArBDmrFGmJI0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9903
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 1:17 PM, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 13:08:55 -0800 Tony Nguyen wrote:
>>> To be clear - I don't think we will directly take patches tagged
>>> with iwl-* Please take this one to your queue
>>
>> Would you be okay with us asking the submitters to resend acked patches
>> targeting net?
> 
> Yes, that should be fine.

Ok, thanks.

Alex, could you resend the iwl-net fixes that have received acks, 
targeting net instead?

Thanks,
Tony
