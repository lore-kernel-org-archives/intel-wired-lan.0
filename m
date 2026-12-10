Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF86606A329
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1eGbfVai;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYUyctvi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 040B381F45;
	Thu, 10 Dec 2026 14:31:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0C7rpvWZpbgM; Thu, 10 Dec 2026 14:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 257DF81EEF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796913079;
	b=nRTsS3olCwrXK1U4DYnNqyjPTPuPGBpwhon9iCDBMXGVz6OaGlHzUFy7LaofyUNYvSBg
	 KdNQSe7rpOW8qocCOZQUZFJLcTt4+MgzCFcHB+CRSg7+nQ2kZtEvalbKtecc0KzL8puL7
	 KbeBcdplR0nAm8/BOqel/C7qT49CHZ1YKDLOQOi1KMT1tIBAnNSAT9J2JHlqufkpPZhEV
	 vU2i2Fq4uMPWtOvXfuTVqygXMIgRy7DnFA+7aR6/knFXUJXQRabEhASpdQrdaMZZMA4Ej
	 pHlMc7NV6zx9zxpnjbd2NzdsjOPHDM7J4acGy8ClFjxiQDBGYdXbfUzQM2PyXaOcCag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
	b=A+XuIAF8YQ+H/02Tfa2tJi6Cdp9hyMc/U5FOEHfNsmbV3whHjNSPsk8XgDvEanuVlZW2
	 HmOj/xohC3/PBJqmS9ds96MVlg7JYpvT3jG9EETNalfRSRAiNGtJ1cMmb3ErP0NL/HjYe
	 A6oC7BWcbSm2j0UzuXSvoHqLju7WEMb9I0gbT13kPnylwcQyh9OTOsb3DchP2MMnw/Jb7
	 bcr6YzTENRWCkbA4S49c03fynRHXX/jk+PqsmRd2fnpPrTi9sSQ09+snc43c1AKDa8DrP
	 EvNxSryfK99b+hJpGm5se4wvzE/ZJnSdCqN+BKAAZZM1LVeJooCCR0c5j1CjLJt1JYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796913079;
	bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1eGbfVaiI2QUwDlLJHzjMsrWcJQGaGLylJ/HRDwcivKOfeJmdJzC6FNkRUCFbhJFs
	 g8Z64e+rvU9pL7lym5dq+izGPuP5DEryoFd07c1QlAQamETSqUSn5dthmGs1OpY4Wa
	 ESgkfr8IDk4cAEWvLk6Fm2fIPrHei1AXkHpPdIrz6ITe9vwd5RDif+PQESYG0xt14a
	 9Bh4AZSHIYwJDnR/yUQ4Pa14zeXuPD5DS4fYPIx7vIMWpPmMTPDGQZ4mS5vG7XMQfK
	 tHLUlxR6VdAW7j24HT38iAFeWCt1YybLqgGU1OT/P/ABQAUh/kdj+HRZHfvDyqUeEV
	 2rIZvm7ARTKuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 257DF81EEF;
	Thu, 10 Dec 2026 14:31:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F0F24426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:31:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DFAC2608B7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HtkeV8RaTS7R for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:31:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F2D6160671
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NYUyctvi
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F2D6160671
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:31:11 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-6b8e2d8df4fso1310898eaf.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 06:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796913071; x=1797517871; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
 b=NYUyctvivNLV2K+bhqI6iPyQXeNZu5EteI8CkB4Up+srKaIEDNpl/u2eBp/QAg3cdV
 raqifNV8Wc08MJg+H5pJ/V1L4qs9USCgE+q91B/kSYieVbCLZl5PvcS3XgUp0gj7lzEz
 G+lHJz3Jg/UqsgGNXAHnGVQswTn4HARiKgBB9t0mBT1gwmGiIQDB+urJ+eyQw3UQu60b
 M/HpS+1GknUHm5AXsfHtYT+dCQaJosBTt1ix5+gLSDRVWOpba09tKqtMqEt37Y/bXvM6
 xQAvsdi6MZXiU/mZXNXzHvY7mS8TIWFn6/ygqdtyPM1jEw8pkb8x5Yj3srBWYUzn0IBs
 pRZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913071; x=1797517871;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
 b=vKx2gIeAj6PFV6YsaB/qz3DjxnElGpYvAMKrplKRWQFAksRn1kc30NzCirnQqN9hbS
 MAj6phP3WuMNqbhCV94FgVFpDJDOrKoX6XAaf6xEe09f8IC2lifKcdBSGZjl4WB7www/
 OCqbQxzYjUv7Wm4cX5pCV1TSNAS+iBRZznysNckqu/6iWQBANF6AWyhp+fkko3s5CBaU
 fMYioU58gUGz+SP7cyNh41WTvI01Muk2uRESXx3ah+qU+lD0qQxUabnhu+8mqMmLCZkh
 DpuFJLJoi3JpAU/OZIBS3SQX86xbN9eBW3SGCEoUZ1QzC0QwxC/FK2qOR1Kg8GM8dOCJ
 JLfg==
X-Gm-Message-State: APuU4Z8UwuQU5kd+j44Q93NZQkIJ27InyLZAeSg69nfXohe1B7AJINq5
 Q7gRaHZO1IVP81ju9yNsAh11mWqXVGSXBiSMDd1In6ZqHnymOmSdBc5iFC+Kn7iIIbxe9u8ic5T
 7UnCU9d4x3AcRGQRl413rv6rx0tvsYJw=
X-Gm-Gg: AZFdTZfO0VwjFloNQyafXLA8d/MRpRRDTRDbOxc7ShXG2+VSHkXFuDCLCziBB06G3eV
 0Ir4+YY0JPHNlDLB31sD2n4Ku9quiVJE/iDg6NcYREMEOCO/4VDj3qE+U/PQSwwBLcXf8erHdx8
 8GTPxoLqzqItr58aLqT9PLn0vuoUlejYQHfvfdvOcnagjeKbPsUjaO6itrRy94vmy6bqCX4YAmp
 RYoJ8lKNVWR/uyY3HlLjMiCpB+o7jrzSY0Z+aUQMDeK9xOi+3jwljWDvtYDMPXfvw3Fg76Sw7KA
 CGojnkv7cU20ZfctULnp7sU1jiVXb5OFCDnW7VZW0VKrnE2B2W6A5msvD/vEPRs0wZN9v9EQ2D3
 LQQeCn+WYvIf0ZNndFSdjZQvnKW45KX7qtFn2whZu7T67UkCcR7sKLhFCc0htpflsRBQpXdvs3I
 /Y/Rjqb4mF9KpF5lB7LI0f5e+15JezPQ3IJGmNxEmiPmCe9SvAu/PL1bvJ
X-Received: by 2002:a05:6820:1388:b0:71a:fcbf:248a with SMTP id
 006d021491bc7-71c29a17c91mr5207865eaf.32.1796913070457; Thu, 10 Dec 2026
 06:31:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
 <20261207-e100-cbs-uaf-v2-2-0bc54dff5d0f@gmail.com>
 <sashiko-outbox-255422@kernel.org>
In-Reply-To: <sashiko-outbox-255422@kernel.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 23:30:58 +0900
X-Gm-Features: Aa3M54o5nbgygqNXFUq9jMbPeOXCLp5NlepYDmjoVfZx69COJoxt8q37wKuWfTk
Message-ID: <CAGAB666i4knVSmKmzQ_8wRb6XVWbYg9zOhNRsWMkG+YncvvO4Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 2/2] e100: fix NULL dereference in
 e100_tx_clean() from netpoll
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Tue, Dec 8, 2026 at 8:57=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>

> [Severity: Low]
> Does e100_alloc_cbs() actually hold cb_lock for all updates to cb_to_clea=
n
> and cbs_avail?
>
Agreed
>
> Because those fields are already NULL and 0, this will not crash, but it
> is a KCSAN data race and contradicts the commit message.  Dropping the
> redundant unlocked stores or moving them under cb_lock would keep the
> locking consistent.
>

I'll drop null set & move cuc_cmd into critical section.

> [Severity: High]
> Can e100_netpoll() still unmask freed interrupts and race with e100_up()
> and self-tests when e100_tx_clean() skips a NULL cb_to_clean?

I'll remove e100_netpoll in v3.

pw-bot: cr
