Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59DE606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 23:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sJQWCRb6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JjSXrHh9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0891606D3;
	Fri, 11 Dec 2026 23:27:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wCJTO6CvnTSQ; Fri, 11 Dec 2026 23:27:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1846B60833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797031669;
	b=F2R+sueoVRAjYH3sax3ZDMPxELzoCCuCnIx61wENPnHyU58LaLgDsihTOksbYTROt/xt
	 GIaEVnDIZSo8zRURI3EOcp9Fg6ajM1YcahcsKiFvGy/GklPurpNSQJUKLZXKaTYXsuEPL
	 rgTyFnuCH/wishe65yjqEi2byJxyJn6Hdwfbx7GgWEXdUbCNOO52zpFEOLZxva5XHRgi6
	 TV6VFnbava/hAaqQiauMxbE/oZgHl41C9aoIbMXG4PGdHH5u/zGBZ352ijJ7Kp3Hr408R
	 yd+ZPegQdjUv632gVkzb91MXhOCtdrhtUGNoEhAF7hFtkZIA/+/K8ZM87zhw6Oeg9Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797031669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
	b=ANv1aOr0zrjIt5P0T3yKYYRNeFsZXBc5cMmS8A73eO1koygs3aY8yrgNuTxXMAOzUqac
	 oTdb1rea8p+JVx5Tvc+91f7ZSyXCkzt1J5/TaeVuUuq/7aQg8gZqZkxrVR8GxCBbj3uBq
	 hyT3kNmotNKMcV6O3RFKVYwlxr5sNapJJaW4DiVjP5rfaXQ3QLM8qUsCNQYztriiZTKug
	 gaIYFe2N52Ju4prvH1g+becWH3pYlwp/JOpcOE0YWHFLLfQ83DjIh/9OUGm5EFFUQv9Ab
	 pVV9Wwoef18GAUjHvURCbHo1voEu6S7ou+1MXXf0BLvCE1oC4pY8YvncbJm/T9694Ug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JjSXrHh9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797031669;
	bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sJQWCRb6fqGgH4zcaqfDHW/KywH8vWcijdK2rxlvLt6sX8n7GFXEEH/eIwB1JGXNu
	 Z4oF92FihPXdrkcyYfMytKr6biKV/ndlq++8Qf169RQOjJoEpClKwpZGnjQfTFc2Qj
	 K11BkweXKxlpm4e79uxLeZ84AlOFJo3JjfJBGz3uze33elK9/P/Ce0XPURldv8klLh
	 BtmZ0hsHxg/CoUCIAy9RIW2nAo/5XNYL7h/Iw5whyC0JU8b8y+FoMXhZt1hvQtmHNi
	 RKKAfRQx/EPlcQ5/8LJYQ0x4SY77IAxwFfzWd3ig9IFmZsArOxbfOBl3+bV5dd728t
	 pFJdirEdSUyKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1846B60833;
	Fri, 11 Dec 2026 23:27:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 420B6111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:27:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2807D60833
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9A98r-39wczS for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 23:27:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47475606D3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=JjSXrHh9
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 47475606D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:27:46 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-6d290b10a35so666886eaf.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797031665; x=1797636465; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
 b=JjSXrHh9cUG48n/Igl2/1gtx70RJBPL0Q+bSe9XF+bSW4VA0CQXiZ1R7c9gCKjiXSa
 0kWDaLwObkZrDxjGpRg5wm/xbqpDWO/a6d+3ch+QQmDPmCpL+u0Jd8FltdVdzaqMlzE5
 FAGMLjlzMvxvoJ0UzHNoc7RblKvjXPBCaI+Lf/qT/Us3BYAphcreNO+fzsiWoP6nb20t
 H6d2ogmfXzpO1w1+Q7tUHlVd811ev/2E3/CfVgYbEdGia1vQjJHq3p6WMtYsJMS38jTl
 MajfLK2ctU0oi65DqcMqllUKToMcFPbV2nG7dghA49hdeRLMe9vpo9Wb5y1dRpmLLtvR
 kk8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031665; x=1797636465;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
 b=DSFZTD+zKLxAGli2LTsA/ioyu4ubQHwypFdfarLraaSM9F5snrZ/G6fWSktweHtBYE
 Xs0DSpQLWxuXM16MoNHaRApY7pijTAHZ/fSGsdjJTa5XyRSGWlfN61li2lHLCCtUjsPF
 NjM3AWaJalXwpXP7RFi0i0X4xAAKpqtV9lidAA/rx7edSNiO9Hk3xayGTqJJCr7PpF9f
 l47uFL+Vdgft9VFUl+XpeG4uqf3gYSlHIdLlu06hyfamm8ajKjvyQf9mCkG85MF1Rj1P
 gDwhcL8DH9AOLiDDxfBbUgmj548KV98e2lUbay/qkgEc4BtiHPVff8UHj9KG1fn+719o
 XQXw==
X-Gm-Message-State: APuU4Z+D6tZDhb5z2GzLv18kdsCd1VcMxS/bWQ13dULT5GqPNobCv5aG
 /1vwrTcUbGRu5ndL3QI7pxdh9XzxbP2Z7F2ujgfGKmn5dl0AqQDvJG5w2Owvw9oH/wgliXMrVpE
 LcoyhA7NCImt/WBZXSAUr7+ANS74O7yoEFl5E6Wp8
X-Gm-Gg: AZFdTZfQogChjgiHFGFN5VI0dftTH5NOYt66GUsmkgg0oWscyFRqBqpiqtN88hCmuUC
 fI46qHyt+NjPB7EyViwNaicAv8SxdWtBVNoNM913XKv/D/xtfrLAeWlX+f/a0lhlrojKmWqjNjY
 68aHj2UI9GBW1SCnUdazJsCLKlgAAe8hX2ZUxf2gTU+VcMoKusafWDwkymetX11lONq9zke6fMb
 mUFO7Cufp+PO/5Iuobu2qQIAUuLtoop1aYb4gjTxGaMJiNqaR1LMVcmDwDPKUsWvPAJtyEWpPXV
 f6vZzePbGIVxkObGvFhCnJMY+s5bVzeY22niHtr1310hNczXLksd8s6/Lsqr5PoKUapBdsJxJeR
 JvHV1DsLOrn+3WlyVvo8M3tjxIJzvgUVGAMRHtSdEgYfvOtcF3oV3aYbBmijTtJ7+s9CHvkO2xn
 /EVqZych7wFX4OB9Vi3EI9lcOV6WE=
X-Received: by 2002:a05:6820:4d02:b0:71b:797d:614 with SMTP id
 006d021491bc7-71c4cf8d162mr3345593eaf.77.1797031664612; Fri, 11 Dec 2026
 15:27:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-3-jmoroni@google.com>
 <sashiko-outbox-260021@kernel.org>
In-Reply-To: <sashiko-outbox-260021@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 18:27:33 -0500
X-Gm-Features: Aa3M54qYmX8bgjbrkXX20jU8oDEdgA_44Y4t_3POA1BiFENLBebyHpvQOG8hL4Y
Message-ID: <CAHYDg1TFq=TW_9w2SECn-YA-ueX2SgVA1Q24Nx89dmD8ioCNnA@mail.gmail.com>
Subject: Re: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> Can setting rf->hw_reset_wait before idpf_idc_vport_dev_ctrl() cause a
> 30-second deadlock on device_lock(&aux_dev->dev) if a CQP command times
> out during probe?

This is true but was an intentional choice. It requires a malfunctioning
device (a CQP command has to time out during probe), and only the
first destroy in the unwind path waits for the timeout. The memory is
then freed as it is today, so the series just adds the delay.

If we were to move hw_reset_wait=true to after idpf_idc_vport_dev_ctrl(),
then we expose a small window where a verb could occur and time out
before the flag was set, which is more of a fail open scenario.

I'll add a note in v2.

> [Severity: Medium]
> Is calling complete_all(&rf->reset_comp) in ig3rdma_core_remove() too late
> during idpf_remove() and idpf_shutdown()?

True! It is obscure...like above, it requires a malfunctioning device
(an earlier
reset that never completed, or a CQP timeout during teardown) when idpf is
unloaded, and the consequence is a bounded wait, but it is easy enough to fix
by adding a new "WARN_REMOVE" event, so I'll roll that into v2.

Thanks,
Jake
