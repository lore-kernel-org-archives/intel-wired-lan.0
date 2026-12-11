Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D93606A338
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sTcaUrlE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJt8oCFM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E16840AFC;
	Fri, 11 Dec 2026 12:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JcXOVJZibOjY; Fri, 11 Dec 2026 12:11:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F7C640AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796991097;
	b=IyVYo3H2w8kY4zXk/6Cf3PCHjMq0Uc311mZZIVHIjoWMKV98eKR+++18zjCjlJzY9Du2
	 nmXprXc7zbe1Srjg43S85FRamAFNc8oLGf5XPkFdVCxVfEnDONb+7FR7ZhuYRr5smhc3S
	 eT0UgMLkC3oDJNYPx49K929mj2jQxdlD67U3K/5NMtDGsyAssl9GHvRXv4uo8o2mZ8iR1
	 Q2uw4eXdRDPRob+JtcrAdylWN6SWTAdDrn6/nYm9xvis1DcpkgCFV5qyt9BRTgaJceKT8
	 Zm4BptaZsEs8hntl8VbBKna4FNRTWm0KmA1PCsO2tOKumvM4uWs2ar2+ZezqqFS5Fmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796991097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:In-Reply-To:References:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
	b=h/9RmVt+Fby4yBr6p83u4R4+qbrg3ML0kbip1kKD7j5pi0sVgrATHwZio7F3GCW6twHQ
	 TRGku20HVYSEv6SQUU7R8JtaVnUjnkpq2StKjdtI9Ze+8GbfnzJyKNZb+l6WhmsuZebXN
	 VRMabio9hcN7g7a4ZmGAUjcwVUWXiFmXlpWTM+Myc1djLRVitev1oxpKP2J6iJWAuhgwO
	 V2fdG4W/1lBDj14ClcrO4zq1seS+im7/7J0LYXkak4CwQPvWMcX4aKyTI40U21rJbTKz9
	 wYPX1MW1inSS8CDr0C6lkWPOnFbPWSxZZPatCDDnqHo4VocnS9ZdIe7gsxcpH3ABywg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJt8oCFM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796991097;
	bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sTcaUrlEW6epkHjmDnbqL0iZf08e3WI5D5dZh78koffTLwfC5vJULvOBJ9B/ckT1f
	 iV70scR1R7LD4dHM9VD1ncsLY3tSj2UaWYzcqmUqs7z7jXqe3xKl/GYfngoG+xv0o0
	 u1QcAPZ3q7t8/BlGSM8MoR3+18f4uUSqvcm3zyxoFz8B4ewhQDnZwkjjoGBHw1nwcW
	 nxEU09SCGyeaAirwz11PQ9vkyjsJCUgahYC8jQ5M/tHM+6Gepn8DLjSRr7wlCovjVQ
	 E4AYMCMh/eTN0Q37l+Pbs/wZ7qr75S9DXEc4MuXHlwPehpqySY/3/l/DGljZqniIzo
	 iqEyiV0Zwtv8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F7C640AFD;
	Fri, 11 Dec 2026 12:11:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD3651BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:11:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B316740AFD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:11:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3_sNBdfxk11c for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:11:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 95DC940AFC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=cldlss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uJt8oCFM
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 95DC940AFC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:11:33 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b8627e0eb2so722979a12.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796991091; x=1797595891; darn=lists.osuosl.org;
 h=references:in-reply-to:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
 b=uJt8oCFMdRFcUm7VoQYYS9QofcOYCQkDlp74ALIp37+E5NcDJCOizI7olH2q4Jfxi3
 NmZp7Riw94iXyRZCbdTdDMKbzmg1JoFGH4MpIrnbXt23hJlqclTqhRhir5hWT6NQNpjL
 mCzVSBKgKC55g+YuW4QGHRs5rPziUhWa8KJhOokkMtgmi/uxw2Wp9gQkOVIgJebsQTxG
 Wmd7zVNvJkQEBSao1B8mPdUEt1g6m/qJ2MWXzPyNyHT+NNrsV1BXcpFp6LXtQGV8IcZG
 aSXTdc9l5TvwlVNq5rDqZ0gLMl/iV2a6mhZdeqOe5DGlnWTSD3aExJ2EkWbE5pVhX5nG
 D4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796991091; x=1797595891;
 h=references:in-reply-to:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
 b=o3q/eikkl8EF09dR/4JZYq3xMgIA625GxVgGXWjUl4GSB2OT7CvQ350W6NqxmQtMjJ
 Rk9DKc1cNzhxVcPpOPwWzR3IaBPy37U8XFWa6iFUf5DohyLxvXFN4AxldOMfSK+cWLPk
 561soW9Mikg6ySD/IRof3KD9eIokudKfLwSm7J7BgE3LnrqcHdciD22PyrrjyHv7d7tm
 mKBaI8TlAwKoe8WSqzWOTpqvbZHdkVoWjYCEPd0t+55mW8rf7BRZzKmllkfatRnKydbL
 beEC5wFVWXBuZA1x8xJa0RMSGclY7ZsnCmwSJneRO3Kr1XHEg10TuOlszKgL+AqalrKp
 O0XA==
X-Gm-Message-State: APuU4Z+WrUpkfezRDwiZqiInsNQCtCCXGTb8X42IdeqjTl5HsGU3hste
 qlHGxQp0vpzIj2tmFVCW7cVcc+8s/zFHLhse7qvUW+I5gKfDdVkS3fFV
X-Gm-Gg: AZFdTZdIK75pDZkhLqpPmDkQYQMwnmbKBcx98JF35RSuSpj1cDgMnzvMqbMEWFuTHHB
 wgV5kdgJwXYRmOsGkY9MaW4HwEeZztFca9239C1FVSQVXgK97hhwKNPjpebbLGvWJOZ1QJ9j6Iw
 Cg1McALGv4lts5vw8YT0ZwgL/uBtsWoHvvPOFcafcSSzSfKZNiytvQ2cK5NZ0WdTEY4fX+o7mpT
 at6EsZS10I51bl5Qc3CByWyU34IpI5/fVvZ0bwiDm0WWZYzoeVW7k1aYwdNGaunAAox22eOzn+c
 dpj2OAt7DLpcFTF0LI/1E2rVb+n+Lnn4kELr2yqOJoF6qkDsm9YujooCZojVWiHMlq/0Ry7iHQg
 50dXPqh281r2FwxWS5OcwgXRiNsqxLDvQoUwycrQHWxsTtW6y71ROsnoV7T8wUDxZXsyw51R/Q+
 6t3UzIFy+Uuq5CgHBu4dOq/ffbJ3M2J1cEbW3F/sVs2tvFH6EvIcceZoqH+kNW//yRaTFZ9ketV
 L4xfXqPpa+0dLgDL0ExEFoBis4oE+3eWmifkioKzBonRVAsEH5AUiugFr7y9l8f8/uIlIa83ch5
 /p3vaiKUtluzuPsNpVtl
X-Received: by 2002:a17:907:8e88:b0:c55:cda4:af2f with SMTP id
 a640c23a62f3a-c55d1544355mr148308266b.47.1796991091230; 
 Fri, 11 Dec 2026 04:11:31 -0800 (PST)
Received: from gmail.com ([79.137.174.228]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d094ff44sm77051066b.26.2026.12.11.04.11.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 04:11:30 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v4] iavf: restore queues after failed VF reset
Date: Fri, 11 Dec 2026 15:11:22 +0300
Message-ID: <179699108213.26732.12249007405899648204.iavf-v4-review-reply@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
In-Reply-To: <sashiko-outbox-262869@kernel.org>
References: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
 <sashiko-outbox-262869@kernel.org>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for the review. I prepared a narrow v5 candidate for the MAC
retry issue. The other two observations remain open.

For MAC ADD retries, checking dev_addr did conflate two different cases:
a synchronous ndo_set_mac rollback and an ordinary asynchronous retry.
V5 passes the synchronous rollback address explicitly. The normal AQ
dispatcher passes NULL, so a temporary hw.mac.addr/dev_addr mismatch no
longer suppresses that retry.

For each eligible entry restored from the failed batch, v5 also updates
the PRIMARY/EXTRA type. It uses the post-rollback dev_addr for synchronous
errors and the current hw.mac.addr for asynchronous errors. The exact
rollback address is excluded. Pending deletes and unrelated entries keep
their existing state.

I reran the same source-extracted C suite on Linux with GCC 13.3. Sent v4
gives 109 passes and 9 expected assertion failures. V5 passes all 118
assertions. All 104 carried-forward assertions pass on both revisions.
ASan/UBSan report no diagnostics. The new checks cover asynchronous
primary retry, stale PRIMARY flags, synchronous rollback and mixed
failed batches. They use userspace kernel/PF stubs; they do not establish
hardware filter programming or packet recovery.

The v5 driver also passed iavf-only allmodconfig and allyesconfig builds
with GCC 13.4, W=1 and -Werror for changed C files, without driver warnings.
The native v5 kernel booted and iavf bound to an Intel Adaptive VF
(8086:1889). The interface remained administratively down. Native MAC
retry has not been tested on hardware. The earlier Ubuntu-backport A/B
covered queue restart and has a different MAC API.

The configuration replay concern is valid. This patch addresses queue
restart after failed VF reinitialization and the MAC retry handling
required by that recovery path. Complete VF configuration replay,
including the pre-existing VLAN, FDIR and promiscuous-state gaps, is
outside its scope and should be considered separately. Automatic queue
restart can expose these existing gaps through iavf_disable_vf().

The retry policy also remains unchanged. RTNL is released between
attempts, but each attempt still performs allocations and IRQ
synchronization. The fixed two-second interval does not prevent repeated
inner diagnostics. V5 adds neither exponential backoff nor a retry cap.

I would like to settle these two review points before posting v5 to the
mailing list. Would you prefer separate changes for configuration replay
and retry backoff, or should they be included in this recovery patch?

V5 candidate and validation:
https://github.com/alopintsev/iavf-recovery/tree/main/patches/v5
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v5.md

Developed with AI assistance (Codex).

Alexander
