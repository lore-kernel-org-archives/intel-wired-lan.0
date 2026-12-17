Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD52606A33B
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 11:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BKAOYCgr;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A93tfDTL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8054640DD7;
	Thu, 17 Dec 2026 11:12:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-S_XIu-j1rf; Thu, 17 Dec 2026 11:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA3B640E59
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797505971;
	b=PMiALWPpQ+9SZrCMlv6jZzTisn8PYn4ajuvoC2r/0spRk+sN8ntkSCsps7Ot8au87vzr
	 eT4vMSB+oQD5nBn87k3mvPjJMFfpkE9Whl2tbJyM5GC5mCXhzesOMx1KbEu81239NpGZe
	 /kLko2gImO+JQByW679ZYMVmKJU5ycJy2mI7VSaMaaOd1cLwRnCrYcEYejzeCKUQ68sGd
	 LIghGWQF35I4A8XE285OeKh6SRMT8PX9QulbZlfknZCuB4Ty7yoMHciZ30i+VlWE8ZA7O
	 0+9xSC1DHD9bASb1ajRdcRz0WwrOk/cMIeUZ8W1OuFFX3iRYeg5jAaclprwJjs3eE9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797505971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:In-Reply-To:References:
	 X-Clacks-Overhead:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:
	 To:Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
	b=oHXqjlhy9gDM9gCwhu6qH9mmYhc6bjrOLMpJM4TwHcW7Fiw44QZXnxar3ff/segRDGCd
	 +Sq0zGDWeYtX6/k7pLHvu/0K6EpYJ01laH97o6Lx6yuAO15i1CzNSSFELrW/NnuSL1n0G
	 vI2aoKeRUEkrhYJ+e+y6xoJBaTjhj3SyymYE7AslCAQTM4dNNx269VP4HwD80Das0HVHY
	 GEVnSJhAHptKRYFy8L6KStHT97IHKEJXjVW71txpQ8/8TcYPzpE48E4fIMtYSNX4HtCbY
	 xpEUPnZt9MpEy4RKvUz0xQs4+MMvxKOOoEsXtITi5WeKmM4jGr/g0cdt7DjRGkRfh5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797505971;
	bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
	h=From:In-Reply-To:References:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BKAOYCgrfclb9cKR0ACNGyvd5T0k7sjKnsgA10IlpAzkTkdovJKeH/aKpb/hEO2Ff
	 XVdTOz/z6tuiqaHOTwMN5JUVPUxgu1RZUA72q6KruKmTBgYhCny92Q60SZWaFNBGyY
	 Q3LXB2rI0rhNJRjD+sMFxxuX0P1qK4ClLTP+ayhik69Ie12HJEVb5GuRpEdwp1rPYJ
	 hQ54wl8E85VFxd3iH4nP8QAfP8Vf1odCMC6Ww9mMTHXgy3sQqOQu1M8ES49NUdsm2V
	 AUfHk3i35R05lqzKNepqHDsJRNrUZUgtCOtwNvAPjgZ4gNU8OwR1Azn40pWWouLjHZ
	 WTZhzwsjdgORQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA3B640E59;
	Thu, 17 Dec 2026 11:12:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 384B81A6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 11:12:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1DA68820A0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 11:12:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 51ywJvmmKj_O for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 11:12:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 84CE28209C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=thoiland@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=A93tfDTL
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 84CE28209C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 11:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797505966;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
 b=A93tfDTLMe8Cj9y/9Xyi5ztcGaXm251/Ravwi4VZL8J6dkrvYoYfO2juw6Xn6FIx2G9ZvX
 l/LRR9L7v8//Z82ieCCBECaw7tG2JGPJix0ET2ggid2yfwnzZNO4KxXF9YI/MP+bbMlHqF
 iFGlj33WIe2FeRRYA+xhTJSmHDqduMc=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-191-yIlRuj-DPj-B4MpssJCcqQ-1; Thu, 17 Dec 2026 11:12:44 +0000
X-MC-Unique: yIlRuj-DPj-B4MpssJCcqQ-1
X-Mimecast-MFC-AGG-ID: yIlRuj-DPj-B4MpssJCcqQ_1797505963
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-67dad09bce0so534697d50.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 03:12:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505963; x=1798110763;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
 b=qU9Fdr2AXYd6O2Wc8F6mjSloUN8AG2zVP/cTQEvJ4xVf9zFDUxcMnPPh6V3plBvYek
 F5P5s1crf/Izi8PWZblVOlxN9Di6uwp3T7GMPUXrVBJIzgLeky/c0RW2GBXQX2y/j2MR
 6NZzvuJccampWeM0j7+yho+Z6w0hljXBJbOVvdmTajYwytdDxpIButA7TCH3yTrxbuOq
 oqLfik1Ck7ljxYE/1yjgtB5sHFkhostXSm5g+fA1VTRqIfqZwlzsl3l2KU7NxTgTY1JD
 /ry3woDtJjWCWYBAdKq2xjZa6W18a1HZzxswhdr7yk6o80d0sbjyltZmGyZeC8ApFJWl
 MF8A==
X-Forwarded-Encrypted: i=1;
 AL+hErFCGUx1BWwoYx5jjMIaRXoGj1hHaX33eZkX9kxg0IQCso57RwIGsGT64sYikR8k3EaLryDh0cbXDpMxC7t/PIA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEFcT2SPMgIZlm1MNVxLWbUtS0DWcKy15JBT8I57C4nVi/y39Bo
 KFLkINgRK5+ycjsataqKZrv9Bss130pj/znpn0W9DNQrGdg4uCW6z+Itzo1QsY1WEB3j23SMtwU
 5TPP90+2V/sWgW0BB4HToK6WfU+2FnroWGSyDPUsUBoPemS18gfSiyuwAf6b46j1r0hTN/HdE9u
 UrU5g/wT6hh4W4aFJcGFpAEZYA5KRSJq0SYEnKP6nWoNm91w==
X-Gm-Gg: AZFdTZcWvLE492h0aZEXCMkA0TJ9FYQ6DOl0jzbTHEHxMY55JT8iWvo/x+Wzt0LSTNy
 2ReqkGLWPUhsW2e5/z3C0RTNKcWCUTCHNJAcsZzfzB0SvUk9ukCi+upRRN/XPpTWZPJPS6s+k93
 3tN2hVIy9Ks5LiQJqSVpBSdL8BePT5xMSPG96UKjIIpmZOsxWdlYtTTp+GL9b11Y/42i9+/owNW
 gW7vfHvLTT7hDzCZTmRljH05K8=
X-Received: by 2002:a53:ea06:0:b0:680:95ce:5970 with SMTP id
 956f58d0204a3-680bd5de967mr431987d50.69.1797505963280; 
 Thu, 17 Dec 2026 03:12:43 -0800 (PST)
X-Received: by 2002:a53:ea06:0:b0:680:95ce:5970 with SMTP id
 956f58d0204a3-680bd5de967mr431980d50.69.1797505962812; Thu, 17 Dec 2026
 03:12:42 -0800 (PST)
Received: from 657599494174 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:12:41 -0500
From: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>
In-Reply-To: <20261216135236.1959324-1-hawk@kernel.org>
References: <ayCVeKTe-SLm3B7A@google.com>
 <20261216135236.1959324-1-hawk@kernel.org>
X-Clacks-Overhead: GNU Terry Pratchett
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:12:41 -0500
X-Gm-Features: Aa3M54oocVG9jvsjndwLARhe-WflGF086wtq4wI1ZfCdFnX-zSdGh_1BntITr4E
Message-ID: <CAPB2EApxm43iKp6sEa-6tx5168g19tvwGo45qYQH25eg5VUjow@mail.gmail.com>
Subject: Re: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ
 IOMMU.
To: Jesper Dangaard Brouer <hawk@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Brian Vazquez <brianvv@google.com>, 
 David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuni1840@gmail.com>, Mina Almasry <almasrymina@google.com>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ql4nNtyOh9qL13cvYzSkhTe1mouyNuRgD0-I5DlQd9o_1797505963
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jesper Dangaard Brouer <hawk@kernel.org> writes:

> On Tue, 15 Dec 2026 10:20:35 +0900, Kuniyuki Iwashima wrote:
> [...]
>> It worked without regression, so I'll switch to it in v4.
>
> Before you send v4, please add netdev, Toke, and Mina to Cc (added
> here).
>
> Patches 3 and 4 change core page_pool and netmem code, so this series
> needs review on netdev. Toke wrote the page_pool XArray DMA tracking
> that patch 4 builds on. Mina has been working heavily on page_pool
> and netmem, and can help bridge context on the IOMMU DMA work.
>
> For the newly Cc'd folks, here are the v3 links:
> - Cover: https://lore.kernel.org/all/20261207090747.2862150-1-kuniyu@google.com/
> - Patch 4/5 (page_pool): https://lore.kernel.org/all/20261207090747.2862150-5-kuniyu@google.com/
>
> I plan to do a closer review of the page_pool DMA unmap approach once
> v4 lands on netdev (or here on v3 if you prefer).

I won't have time to look at this before going on holiday. Please
include my personal mail address (toke@toke.dk) on the next version, as
I won't be reading my @redhat.com address while I'm away.

-Toke

