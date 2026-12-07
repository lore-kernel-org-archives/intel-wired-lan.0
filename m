Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C37606A330
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 13:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nWQUa8gr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQLN+3Yu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CE0380D50;
	Mon,  7 Dec 2026 13:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y5ji75Zu7JhA; Mon,  7 Dec 2026 13:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A84D180D2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796651897;
	b=lbo4yrWOWUXhTVLYq2thv/CUeZ6E+svqoxBRms2kwN4Hejg+It3ZZG8Zl/CbvOV0CVgT
	 SsjZSe+1iwZ5vvwKloBeqbyWUkth1AX1UXK5TT3nmw6WQXinzbXtVkGt3Iaj4jA4rhydX
	 Oq9WWkRdmDwlbDa35ZAvnI7ilTIqlF6Jv2+y7hVo2LNTkTg51Y6MvzlKExjDxjCpthzsN
	 b8I0nniMZh5lFbpAjmplrhlrfPw9kSUjLjhSkl07lJH20XUDlw6lj9u2U52RVFaQ9ItMl
	 ZTUpzvCNrSamwnMO3qnpJvuNMCk4WiUXGicBHsCVgtej/N3cES9e5p7SSJgwGz+N2SA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796651897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
	b=q8ekH8CJglN3xB0zghTipsiV+v9kQL33b7cXwikUMysAVyObZBTdkJccNqrTbzbQsGDf
	 4P/CcF72C6KwU1vV3e4yYbrUTxFyPEFiu3dJviNdugFhFTguu/o1LXRZGd+S4p4q/fV+3
	 6St2OTsTgLUDbesUQvJ2QnTXAK2NCqiLi2Y3Y2C+uQdOYffbPL8QQ8SA1lWhpDpan3+3y
	 CtZuIN9GrWJ/UO6js0s64o/wsoe70E03rwtTBRri3fuFbLS9Z/2zrADqfZi9jvkJBRCpa
	 CbWixW3lCCF2WnASbSnax1fJgnjqNY0yvNETizEySUoBWpGTdHsJhVltlMg7twxIrKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQLN+3Yu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796651897;
	bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nWQUa8grefVi8L0ECrxKl0G2qARBOwRZs69LLeMclBjjrYkNMjF5qK4YQHHAzgoes
	 CUwf65Bkbfr+LIpQ3AY1KS4B1mkNtCK10WH8E09PglYoiuWliiKvjMGftf1wQhoSHC
	 4i/ytdPMGjicbbMTHXOuEE5mcpRcGvkA/rw55GtxyZa0W6uj18OnHds+8qmqsw3IWQ
	 hJXGEUp1I0BC2gItl2mpFT9cBqca+qIKvtgbCfQpv8SkM5+/7BUAGrZ2FUGZjUKhW4
	 wtDSc/xaxzZsy+07ex22eyyRQzuL8rGb33Fo+4hfZcW7TviPSyEx0y/cINNrfhXvA4
	 OfrQZVju+zf8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A84D180D2C;
	Mon,  7 Dec 2026 13:58:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C5B342A8
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 13:58:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B6E6D80D2C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 13:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aqfEPmX-f9E5 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 13:58:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AEAB680D29
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=technoboy85@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=bQLN+3Yu
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AEAB680D29
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 13:58:12 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6bab377105dso3972656a12.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 05:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796651890; x=1797256690; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
 b=bQLN+3YunmnlKaDW7qZdLPYF1CVcgFefs5BwruBeR+ftvyjG5YjRE2Ra/2m2FWktpJ
 rstoda/bUdZmhtG6Kqt3WM516VtvmXOMhLPYxOYP8yb1xXM0J1mTcEiJjHa8ASGHFM20
 quZ/NCBb/WH7p3kGQl+HFCHR7BKTaq3SdOuTy6u9NUNJ78Cxhoiy60gWn7WSuDRg2iTN
 FYH5RnujQU7xYrBRSkJKSzRWr9fSJJd5behf24TGzk8uA4rP/NNYl2GCw8uSBBi4Y9m3
 x62uIx0LO/AMGEP8lfBaae6DrCcKytCX4rJ4GKCeMAbWWBF1+BqNvUDznzg85MJlhp4f
 RBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796651890; x=1797256690;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
 b=PLw70v3ga1jQRjnwsU08+YGdtLWJqbBHVJrZFqMQ2u1CBxqb3tPonMaG4aguFvzBWl
 wSAvw7lu+MsCFUQcozBSnWp6uOJ60MKtXgQBBqc+Y7MkSyOm7Jhzz4+ANMItf7cne/B1
 7HMi1rhIZrDi4i7Ac+/ElY4O4wrxTLJuRC51vu3L5UlUU9sC8KD8ZRaM0GLPvDxAWyaF
 G4VKIEzlJaIIWa1qzwMwPqqdboFT9QDRyUMcR5q4ncPc1yHcRRb+cJpysCkvV0DGxGix
 BeZyedxdW99cVTu0acMDSYq6bCqGCvo1XFIWfJTQhINJF0QDpja+eAqg6Ne5WvNOLk4O
 ESgg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgEEimvxDvio1DzLXW5Shm9KK0O+jtTYGSFzablfdCeHrPiwelLCdrzTiuEoCepJolbEm2wlWPF31vDtY9b4A=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE8pfpHPBPfESrhzJ8rhFpshcog4TguupPqdqZ4v6SIJ7veqi45
 0LF25Vut+v1N+Gjlk7rbVl7GUd7xJzTwxbRaStlw7RJanrtENbYiFKFcymJ8wwFf5hw6HmQKdm1
 2EwiJIjmv/+7RL5orfYwjWjNhEb1pdYI=
X-Gm-Gg: AZFdTZckJiLyqV4j/WsIY99oZSIBVKPHSnqNdhD2EIjF+8EYnxvLwAmStKLRqjnR6dB
 vyirbaAe+Xzp6/JyMctXmbU8MZoFrKl3ZIN0GpwQru82+oEMHi+KyslG03Ho2l3lOkMrhFY+hiF
 wKw6XeLDozKtRmbsOjj1UdiYzQZm5FKgUzrenjwEGmGDrU1xhGWYkOh4ZJnhwY/4MRqFovprYA0
 wUze3otyiI/Qm9J3hNBvpHX8pb8yNmp0JzX+V96hlG5FLWmYFlEWxJqWt1RXLz3a37+pWnVD+IL
 aPDYfA2y3c5ZWV03qF7u/WcEzZ/6PRJ2BROmWKKVsVd8dR5HgeNjxqQ5MlWLceRrV6COz8Q2AlV
 irQK+QpHnCvV9qPZb57uJgCUbf2Ar4+1l2kNSOz0=
X-Received: by 2002:a05:6402:c9e9:b0:6b8:a703:8ffe with SMTP id
 4fb4d7f45d1cf-6bcc04e626dmr5424088a12.5.1796651890090; Mon, 07 Dec 2026
 05:58:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
In-Reply-To: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
From: Matteo Croce <technoboy85@gmail.com>
Date: Mon, 7 Dec 2026 14:57:33 +0100
X-Gm-Features: Aa3M54rtZE168Uzn0BOqBIGCfQZXMFLNBb5Y1uQRtuQbSMbDIPgg4Mlzdsc-LZA
Message-ID: <CAFnufp01Ogc+9U6s7WAqZfMWRjgFtTgK=cezc3DQUfMrCaPCQw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>,
 "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>, 
 netdev@vger.kernel.org, bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno lun 7 dic 2026 alle ore 07:05 Mohsin Bashir
<mohsin.bashr@gmail.com> ha scritto:
>
> It may just be me but somehow I do not see patch-5 in the series.

I received a SMTP error back, I'll do a resend later.

Sorry,
-- 
per aspera ad upstream
