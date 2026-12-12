Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B5F606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 10:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0NTDKhXj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbMEoCd7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC567811F5;
	Sat, 12 Dec 2026 10:55:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nVJ4iTdaxJ7T; Sat, 12 Dec 2026 10:55:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 40C7A8120B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797072919;
	b=M5sGRjE+hWlpgX7El8X68yh8WHC+MfxqvnpnI7aQoG4HVxYYi1QwEVVhHTS/Oss4PCH7
	 GF7Gpb5Fq32GV91BIsR5qdI5MvmkRtuNJ1mxHKDbuyrxsP5HsCN/2FjaBh+5uXMg8dFxV
	 YoIn+84rZCajG2XtcPgccHFJq/tBvljmmwXK2N9uwZN+Jug46cB9W7HfTLt7JrlF9i3LM
	 Vyh4jfJnOHB+yEZ+bQwtIdpknpn14ZLWWhJwvcIm56447wfwU+Iir5xV/uxWywFvVwNTo
	 vTtvx9bs0Y7XOsamKl6Cw5wIj8d5/jNBKKrR83GL/vB6iDNSYXXq5vhJZpci5+aNyIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797072919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
	b=CluT7XZzLoUQBRE0DPW3u9bkCPkTYfwzgIlis5QOvSq+BWdQSFuVlnnAs65XsvAOsiFq
	 mL8KJSH/xC9p7TGkQpm5Axb0gL1TKUzNzjUn5lM17s2G6L6WBxqBI8Gwq4h39wdxmUAAb
	 /VDNtIs2hoQHwOnSpMaXeW6rtki6fRCqLD4UlY2j+Ed4JHSoOpaK6Mza3c6rzEt+vtJ9M
	 2QEECAvIp7Qu4edKj/kJo4OGNQc8vto1Bbqg0mhk9eqYUCkaIjZiA7AY8TrSJncvVDZp/
	 m1iMN4gd8De4goZafHITGX35Lb5qFuGdZGcoG5thABLIGwlddO76H1jFjZQRct2sFjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797072919;
	bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0NTDKhXj+b/Z5q9csH+NK9pPy/89SL6yPeUHwk655s2N6m0Z8lMIWXKMvPWmrYHXl
	 1ckmIuw7NjpAefDDPM6yXuaMSSB7SKto+h7tIq06dUHf5EpzqMkGpvyqIiK7EQVGV8
	 xbns68qIMGQrXY1i0A5VCBFqzBvZAezL8Tcw2HG23zjSeVrChLII8V1hwqsUKpa5NL
	 sq7Lky0bVC4eLP/lsnzYPHOSYLkk++PPM4bT6yeppVx781Bl/5yLx4EEJvmN4Bs9ID
	 2wY3uXIVsisb7MPae1CpqCwEJSk4hvDX0hGxOaBTKQAU672Iq46NdL5HeyU8YAXNyQ
	 VqA79EiFpYBNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40C7A8120B;
	Sat, 12 Dec 2026 10:55:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3069536A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 10:55:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 21B594007C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 10:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wos-4QQA9n9f for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 10:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7409D40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52a; helo=mail-pg1-x52a.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=wbMEoCd7
Received: from mail-pg1-x52a.google.com (mail-pg1-x52a.google.com
 [IPv6:2607:f8b0:4864:20::52a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7409D40070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 10:55:16 +0000 (UTC)
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cd69954c755so1347742a12.3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797072915; x=1797677715; darn=lists.osuosl.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
 b=wbMEoCd7qXVogmqxguo07pIBfZAiBIhlvDD6JLWqOKKetm6uE/ULFJq9YZllsGfNBH
 YiUnhRjYwtL+ZQshEOAKUQpWuAgqFd8NcFZveKpRVVlNdqbMsKRPoggszq43y1A/wYPY
 kPcZurUi2c3lytKNa9HC0ejgX+3PPoPHTaXeTbk6l+bedsfcWqkj0rA7S9+SlS3BK1Eh
 JKWhc9r36FUl1AVIOA7p4U5+Zvdw+kE53VMFh/haN2Zl0jsosxw6PYKBS+hQk+bvlnN8
 7DtDSzqWMauSW+N+83rOz1Tx4amzBRHfLDUS5Y3sC1e0HRBW6YgogGqHT0czUGpMH23Z
 e6hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797072915; x=1797677715;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
 b=2dyK26TGYOhcN0p5AmqlQfU3QXFebj0khtryx6dxdxbwchK+4rzq8TYKtkll0/68lk
 TaGW74UIUnGwikNxpuLMGLPA9ZtBpJdo1L/SiuZDhYFuEosZNzIfwEIEb/150vZB13lN
 HXflTpTomM1K2fOol6dreq4FwmESL2fJNq53UI5XRRnm8PM8mx/OzlN7JcMyNAXU+3on
 /KznzDjj1aw6LWG0saGa2hokTDLIsF+46QEb7SXm/62Z5WHJXSL/vaI95c/V3srdcqhF
 8PW3EU3o7Pcm6kX7P7e/Kj68lrFazu0yfFQh3K+wZsTfCOME5gRs3J37MZKAJA/DBXv8
 +cKA==
X-Forwarded-Encrypted: i=1;
 AL+hErFQgidP5vmOLVV06Ja/yBKSQWhBClNEunE0rXUWBRQwZyalc+/kt+wMQ0/owlyALUsvjD1OEv09GSsd8faa+es=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/36FakmA7P4kwbV1fXmCmwpun4q4KS9JrWEPMpoiGfP7n1vZgd
 0ZDnvKZRgn0uDYWVgWnhA55N2nmlwrgpRcxTWLO6g1V6M7hVG/nYTNqF
X-Gm-Gg: AZFdTZdBxrfv8JWGfBPAWBR8XmUfflSJT+COu0L8sHYfZNysCCOJA0kNbPC+/ecBrw5
 wcUZ4V21wDO64CVikgTLFmXSBkv5k+FPlJQD0rdamQ+ajrVHQEv+gqqVtkdtwUZGOegm+DGGjHm
 IhIi29OSTk2GayGiVWoXkwG1zwrvBgu1AE44rpDxp0x0ZyVVU3/RVO91o4z/OV+kNZJA6tHXiPs
 gAVx5rXyeLKWvlZCTNCWvJoEORDenU9pNkHkMxP4m3tkovbUl3UfFxxo24+g13zAXdlDTUr882R
 2Y9232tBXsjRoYbY4JVUjaupYrA17bA/hY7BvR9xKD+SOYJkEgvv9xEpsbX0MfW7mHJ7e8Lzkb/
 FRr/WHW3BmWJU7D3pp1YaDDHcFuQS9uOeOTp5iC3euZml1VRGdo7bWkRSdqs/JnifGad8daR60i
 MVJTsfP/JxC1sZR+9xzbt3Jn93EzsJleXYfS38kUqEPjZZ859EfaPFmkx8Lh1E6NfJ57zYE6Wzi
 orIQvRb4OumryDXznx+7DMcaUcIyoilczfk65mnMBMd4Mi8G+0Saql0MpQ0H5S+dkqluk515vtT
 kW9Yt2m29qoWcv1frgpBBDuuwsAOTHxC3NeKm1lBrRh6sj4P7Do+BjDEwOOOcg==
X-Received: by 2002:a05:6a20:7f8e:b0:414:a197:5709 with SMTP id
 adf61e73a8af0-4234190ad68mr515496637.45.1797072915457; 
 Sat, 12 Dec 2026 02:55:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce195c708d7sm3136917a12.12.2026.12.12.02.55.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 02:55:15 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as
 1000baseT copper ports
Date: Sat, 12 Dec 2026 10:55:10 +0000
Message-ID: <179707291049.2574063.406508289232208682@gmail.com>
In-Reply-To: <179706084372.2541082.1987419293392896213@gmail.com>
References: <179706084372.2541082.1987419293392896213@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  i40e_get_settings_link_up() reports I40E_PHY_TYPE_1000BASE_T_OPTICAL
  as 1000baseT_Full, but i40e_phy_type_to_ethtool() lists it under
  1000baseX_Full, so the intersection drops the 1G mode, and
  i40e_get_media_type() returns I40E_MEDIA_TYPE_UNKNOWN for it.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only. Hitting it needs
  firmware that reports the 1000BASE_T_OPTICAL PHY type.

- Testing: compile-tested only (x86_64, W=1). It was not tested on
  real hardware.

Thanks,
Alex
