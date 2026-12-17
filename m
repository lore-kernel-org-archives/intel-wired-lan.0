Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39990606C24A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 16:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=St8bD2Ow;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtTX9VnY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15FD940F85;
	Thu, 17 Dec 2026 16:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0l4gzjThAPax; Thu, 17 Dec 2026 16:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 834E340FBB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797523578;
	b=cGLZze/f+kYF+/uVZNstYAZQKBgB5s/8oua+PZ8gj/vwkAKLjnVQdKWL+nEucRJhy9D8
	 ZQbpl8KNmp13cP7SuyYzaoD6QJkv9tROTagpTerj1j4Zferi/EIT2YWOapbLwCHb1GS70
	 0C0GoAdJs78KIYJ4sx18pyVmTMLTBNW0HACFrcwz1MxOS5jmcoWQZAEl3vmrJIVQeXDPY
	 PwjdniiwVWxxGJl3iFgn+uPX0l5Ic7lg9/VWSeJ7YiwR7nTY/403EcyzHS9wOTSdgUoM6
	 HgJi2m3RO3P1hDMn818hAL23mMvMD1UM6hjdjvwzssgXQLFIXAlHsJEuT3MxGa/2Jvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797523578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
	b=FyRPPOP4LoCYUmSLQ8LbIS3xrqEbJFrLrlY9ddvmlllIRkUhyZQkcd1jT+EQC3vxZD5Y
	 my0V2IoZecjBX4ggVN397QLuGK3B3+QaImghJADt3oQORcjbOfSYIKZtgb/86OOQhPwoH
	 3jEeR6kLJQa+SmPoiANqZcyQGGyuN5VkVlA+Wc9x7GfF1Nhy8dEedZO7mnMtCxIfaCZaZ
	 KOqmkIUgVuJHQrUzLsxFOTmXgMXWiTRF2/y6P2kkGt6aYWTZ1rfeySqAbZzLKNMzwNNVm
	 GhUE9LBJtB94yyUw0tNm32Vr3Z/QAiD80k6sMT/dHTtfUpwU8kB20LMWfnYK3P+WqiA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtTX9VnY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797523578;
	bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=St8bD2OwlewIyr9T2Km3QL/bAz4wNt86gY30mXLWBSdoaUj8QyFp5bJnUo9LiITIU
	 nVAdWVbKULQFcmx7/FLJ7mbpnRPc/IfH0UXmiVDbGULpQkUM1oopMRoUx0Lghtbs9Y
	 vvIxl80OArCbK2d82sn5GLgwRScWngXkYFwOXRfypbjSk67gz6zMiTOD04mxPYPQzn
	 q7o4uMu8BrYmsINNpaqCBmrHN/Dd9IOODVrH75VyioRa5wu7fpfxkEoOI6fxXNxOA0
	 epEGdN3/CeL7KDGYrWYFxxie31u4V+XDyJjlq0JVdpxtnP+GafPMhKMENhUvhpNCIK
	 Ahb7HsXvumx+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 834E340FBB;
	Thu, 17 Dec 2026 16:06:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5207ED3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 16:06:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4436A40FBB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 16:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KcKkxD6Esnge for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 16:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 70B1D40F85
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=gtTX9VnY
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 70B1D40F85
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 16:06:15 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-475920b9ca2so308276fac.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797523574; x=1798128374; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
 b=gtTX9VnY7g7pz43m9hBGYgCc9tAD5Lhu1YPx8KeimVC60L7j5sgTAmVFtwJsIvF4qa
 baAVv69L7+UsiAhbOU5g3YIDHCFugCUlihgXR9S0nPIDytfBg//OScZZjAcvvqIHxIml
 a1AnV7kpwINd2WhdsplJC3yoE+Bj7v58akuuHE3+iWtslYpq9nH49gRVlnHNLaOtF6Wi
 hE5JvrtnNJbC2LWk7F7raMyK3o8uk/UpwVWeeG33SA3TAiswLhsVHxbwpNeEoDl/4jAo
 kthDrFr9fF0pP/cFUCdvrSy0wwDX9q8JohZR4DOL9Gg7YbuqdszCic2oamk0hGBxzAzu
 8bAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797523574; x=1798128374;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
 b=IwGTr7ZL3Yyugo2xbpHz57gPpAtkDF0YMw4toPGfhaN8FMEzVNpqGpwNX7J1HyUuzY
 7RnJHJ8MmbbQN+XMS/wizXKvw1qt2kAeqFq8bz0LdFB8xejPyZe5Xxy1+cL1hc9gdVY+
 dVVEWG+Izi3CobmF/kPcOlgOlGVCiQitjTjKbxtBPF8Rkfoy78Xr1sELc+c0sjg42UQh
 PEi0H4VNW+Zgo6EFixKERWLDDHL+qXbi3jO6SKH/xTVcfmG+40dQsf+LXFsfoJSJmQib
 wzgI2yA31119/E90kvuujXgny7c1z0nS60Ka+riXbut12aviv7mN0WEeIE2xghm22T05
 CHaA==
X-Gm-Message-State: AB4q+uElLZ2GLoPtCT3mDMEafrAMoVXPsWpzV1qBt6O+85boYdvU6/5J
 /wc5kHGt38ztE+wVAW+yAFEfSpVuovN2ClX5QDlqqz+fz4WTNC+V4xDgz6BervKG8DrfRtE9Kth
 5W7FKnivrcPGfBJ9sggAmYcSlNuE/uU6bZVnggWnB
X-Gm-Gg: AZFdTZdn4mOQpKHSFHuZc3Q4hsnE5DAjEf7hVrz2NFeDZVvhNM7hN7vx0nAEUWR0NTM
 iqpI0qW/aNsDuCmxqFT7L3wrCMTLCEWbncZGQJqJ6a8WEANzmvgW/bYJucz88tPbZeQap5QOxAR
 1Nphe1qoKJOJUY0cobVoK9J1V4LIcLuR1Y9AhZ7qGI9Mi/LCer6fX8tX389AT0rcvI+R1WRee25
 fBcxJ+HI77+ntGst66yudNvFMxfkzJITba/iawVCnl8M+aGqUFW0LzbmdSs6cvUS0AKq09zTOD+
 BD50s2BUbJA59opy1BckkkwhWEQSQRVk+L9MLDaLJrY6hEMI+hONhXbvb6SU2rxyeuMfaueVS+f
 G22nMWLi499e94UWz9cv88Qp6dJOHFa+lw/+eE3Zeh4EA02DmkX0V76ajopnK2u8OJemhe4nYDo
 24VkXFKkGS/HOcKwikRejiy+Yu687jfu2wUwRKRNooJD6JsVRCwtpI
X-Received: by 2002:a05:6870:b0a:b0:4a6:dc31:5301 with SMTP id
 586e51a60fabf-50c8db4552bmr1668138fac.15.1797523573541; Thu, 17 Dec 2026
 08:06:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com>
 <20261217142100.GZ32164@unreal>
In-Reply-To: <20261217142100.GZ32164@unreal>
From: Jacob Moroni <jmoroni@google.com>
Date: Thu, 17 Dec 2026 11:06:02 -0500
X-Gm-Features: Aa3M54ol_wZqqKytJYL1m0r55JKvPPsHnh0GTNj5qpqP685jGjN6I9_4BJhIA7k
Message-ID: <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: Leon Romanovsky <leon@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 jgg@ziepe.ca, tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
 jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
 brianvv@google.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please don't target RDMA patches or series at mailing lists outside the RDMA
> lists. CC them or add them to the To line instead.
>
> Thanks

Okay, will do, thanks. I was curious how to handle this since the irdma
patches depend on the idpf patch. The idpf patch could go in by itself
and would still be an improvement, but the new events it sends would
have no consumer until the irdma patches land.

One complication: the idpf patch depends on idpf fixes that are not in
the rdma tree yet, so the series does not apply there today.

Just to confirm: should I keep it as one series targeted at linux-rdma
with iwl on Cc? Or should I split it, send the idpf patch to iwl-net,
and send the irdma patches to linux-rdma once the idpf patch lands
there?

Thanks,
Jake
