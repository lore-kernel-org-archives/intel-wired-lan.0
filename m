Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBFF606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mlMaKhGC;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGgkO8wK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C841940AC6;
	Thu, 10 Dec 2026 01:40:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g5zT5P5Dhej7; Thu, 10 Dec 2026 01:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E13340B07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796866835;
	b=GfDT9fTbysDj4rRce5JKjm46dB8MLmVtYs171OV5oDFqyqNN9aDEuJ+9RylHfWb+7sv1
	 iKioZCnPOOcHwbrpeDlgJ0AV8Iet2Exaa/nWMn9kSiFLafNjKjG6h/MJxBTw0/Wk9O9tR
	 BNiEwG+9SkU3vbmyrlTpTs7d9+ZG4BwqlFW9DVqVv/jjcTg9j/Zf46Gmitc4cpSe77f2Y
	 KcwsK7h1ZAUxpp0OYTAyIwcfWiJ/yio96G2oqyyjYHVpUPZUbsDZFO+NskO1j45NAFu5N
	 K1CkPl9VIJrKbh7FPoFsWQ3UvOsFb6YeoNT7yD+PVSmIe9+qnzmwn1mUB1VNvqsJs2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796866835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
	b=L76rTFqBzPaGI59F/klr2UnKQ1THpoNArUOC9EmJJgCGFzwbxVK9X4qtaqkIXDaWjWX5
	 mjMqeTNiLT78gxJMer7LDwW0Ckfu5Z1OI16UNpcchr3rdkxwrhh3cLWoGtr4djlxjH2jd
	 z4Df0PWgg5UaXd+NYjntfAD5MskFVt56y6tg22KT4TB29TOslVcqtrETGQWWHu3kxymEF
	 ZJdEL+WbIOxRuA2Hc0waWg2RmOtwfGyJdn1Iifbp35anw01pktbe+sVp57mRlP9fxeTwB
	 Z7M4M1M3MCa/TuZ1g5NEOVu2RpOFQsJQQBnTrRQJz7LWL78Cjo7EhAskNcx5G1/Nzhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796866835;
	bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mlMaKhGCMByHxPkCsmq5fYWPv2bpYeLqqJcRi4yPch+fSj35g7t8+7IjuF0wEUHzA
	 Nn70Ured//g/1+y2+ViPbFxkCy+BPp3vQxDEO2KLBOIDEdTunQJS+hW3d9HFSAP9Sp
	 nTwiB5tthGLeYzbJHHbjC908BeTvfEh2Dss+29gxiHmKCTcftx+jm78xU4X2aCOw4k
	 oWwpY/f+wHk0orxdoScI+w2P5Tq2SFTfL+sQt5rKWjzyQirYDWKUmvuWc1h+Lz7OlV
	 B+fFRaCCH01doMt0whvgw5rQ2CIa167npnaCd3SV5Uvjz/QuDaKHsMdFKbLSZsmFd8
	 5NaRBocxGMFgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E13340B07;
	Thu, 10 Dec 2026 01:40:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1387D2FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:40:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ECE0383848
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:40:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hbiu3Nkykbxp for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2103983842
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3dwmaawckd9wugjjck9emmejc.amkglrcj-ugpcb-j8ljgqrq.mqsmqj.mpe@flex--willemb.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=TGgkO8wK
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2103983842
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:40:32 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-949b0d322fbso231360985a.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 17:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796866832; x=1797471632; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
 b=TGgkO8wKg5RjX8ugFxc3Nb89m6TPPeR4IE1RnH61SIm6LPrd9V9XgLfQ6yaVjJ93Vr
 lqf9A5bcYekx/zflU3G4T2p7VmmK6aEr+CcR0AqTMkDzHJhkFG6S58slV7Fm3vKRQUXe
 YCkc/21rZ3sxu5tTOxCNr7At6euErQ2WEPkPqw7A2sGJ0WnX+4UU3bWdspybl5KjSgpy
 JoUNQrpq2gPsTjFqoLtBqUQydfj4UsFfJJ4Vv7XMXS82j5ZNNDjxWCHk7DO+PjWp7eYj
 0ZoFDdYYx2+7AGdc9gnY7uFIn01bjyG8keZ0A9dbhD7ML9JDho+zHXKeIYDZt5mxW/GE
 QBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796866832; x=1797471632;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
 b=B20pQ1QA86srRqttudgWq4hng6UE5bK0okNTbaelc+ZkI7+ATUGV2MnK24/lLARTMb
 pr306gPSrGfg2o/owN/wlnbEiHnhNeL+AT4zYlzqFO74ATg4iK6gcppmxAC6F4z2UeRQ
 Bj5eMCLJ490T/8jL/5h1Z4TI19o6UDdBOIBTLZ+XzOhmVnpQjhrU0ZAUXuALlQqSxl6m
 YnbcbnE83Wsad+x/9KKA1DHecmaRe+b22+0LmDrXxVCgE7z0uvDOhc0IPg9O3zt8f/nW
 ndmTSR+0/gGVg17dmVg+aI4N/HcmDFIsSaovXrKQzdGSUtcrs9pTM51fChlnoRQvjJgc
 S1ug==
X-Forwarded-Encrypted: i=1;
 AL+hErE+Zr8+jFqYrJV/2j7Wpcl9j3WJeTKy0mq1Os161olDN1YbXeERtueaGq0hLo5HhBLZUDSHIz2qXcApg+C2jMc=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+fwrS7CUgx1HkCJOmZvyyNEGmGCVxijM8Kcb7WrMRU7QxmO99O
 Ac4jOFoKAUa7WWr5o4Z+d9AdZlhIDkqZb+uuOhWLif6pAW2hYVdIhRTMvFOV1tqSSQOCyWFpx+0
 WyNXNOkgZDg==
X-Received: from qknpy22.prod.google.com ([2002:a05:620a:8796:b0:93f:c1b:9052])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:408f:b0:949:730b:53e9
 with SMTP id af79cd13be357-94ac2e714fbmr877346285a.31.1796866831361; Wed, 09
 Dec 2026 17:40:31 -0800 (PST)
Date: Wed, 09 Dec 2026 20:40:30 -0500
In-Reply-To: <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202211046.3007751-1-poros@redhat.com>
 <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
 <willemb.7a267629888f@google.com>
 <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
Message-ID: <willemb.26840405e7fc6@google.com>
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: Willem de Bruijn <willemb@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Willem de Bruijn <willemb@google.com>, 
 Petr Oros <poros@redhat.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 Alexander Nowlin <alexander.nowlin@intel.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, Ivan Vecera <ivecera@redhat.com>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tony Nguyen wrote:
> 
> 
> On 12/9/2026 3:13 PM, Willem de Bruijn wrote:
> > Tony Nguyen wrote:
> >>
> >>
> >> On 12/9/2026 2:18 AM, Petr Oros wrote:
> >>> Hi Przemek, Tony,
> >>>
> >>> this series is marked Awaiting Upstream in the netdev patchwork and so
> >>> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> >>> [1], so neither is in the netdev queue any more.
> >>>
> >>> Arkadiusz reviewed v1 of this one and Alexander tested it on
> >>> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> >>> reviewed all four patches of [1].
> >>>
> >>> Could one of you ack them so they can go to net directly? If you are
> > 
> > Why do these patches target net rather than the usual Intel process
> > through Tony's tree?
> 
> There were some recent changes [1] that netdev would apply Intel patches 
> directly with a review tag from an Intel maintainer or, coming soon, 
> select reviewers.
> 
> Thanks,
> Tony
> 
> [1] 
> https://lore.kernel.org/netdev/20261125124652.3843638-1-poros@redhat.com/

Thanks Tony. Applied.
