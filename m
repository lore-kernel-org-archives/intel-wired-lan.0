Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEC5606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 09:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5RIFygx4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OzebczJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9093605DA;
	Sun,  6 Dec 2026 09:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ab3wBFjE6xEW; Sun,  6 Dec 2026 09:56:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D89CD605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796551008;
	b=NzmaotnF7LDKL4i0117ntzS9MznVLgNuwkg9v8M0GFOjenQua2liq2EvWgn1mNlCGDNN
	 CoYY3asLHoZ+O2N3KYVPZ6GoN2gMso6nh5I8NoE3wns/j06zto6J9qGQsAh4Fm7GipaiC
	 DmQ/i0jpZzHUDfpfQ+p8hwLN0xpoQfto6tEUbSoI3Nwq74sMwFmlJPwlShT2ifTMdS96u
	 KPWQA/W1uH019gEA6ts095W/qxeKhkeuq5RAw8j470T1Mueb0w/etcE8oNLmTf1dKZc8m
	 SsiH4KOLTGEcpQzMsZvrr8zqY82llMcT8GvDOLu4QDRUtsbMzUU8o5TRBcg28bZEstA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796551008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Cc:
	 In-Reply-To:References:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
	b=K1J30rJKYALeZWbs0TSVgycxX8c9xgKpSjQy/0YMjIJ9Zt8/jTb1QnZ5GaMPBNKhOeC9
	 M2jkley2f7mnPinIFP3HtHJc8hRPC9MDo19u9eyBqySmB/8Qwr/NZrlKzHjCnHQZJwqK/
	 0f7e94a6bVjay+kS8ZDmw/QvXHI5OF1MEsWZEKWU041dmuKcvO8lWdO6O0Tz6543CbHj1
	 +4N+Yr4Es3G40Rn8awWyKDBrwV5Sc5eDjHpo4+Gavt2SlrVr7TYfBEy+zpza6yBdVflY3
	 pgoyFAET8a/j6NLelvWOV1lZN2RN7jPz2w/CA68FLebP0yq3/X1/4jVKTZUdTKRUeUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796551008;
	bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
	h=From:To:Subject:Date:Cc:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5RIFygx43eHcVUrxAJLCJhKHdLGB00PFfyIcvU8NWh/JQMDtretUai4hJpPAYAZTU
	 iLDsTLHPo4EsDIcgqa/zFFKN2bcStcihesace3/1ND6B17pZts0JZgyxHr14cGNQhI
	 HbiLhGF3dXWrffa6yNGqIf4REEiwWCC9U0rtbN1W5s3Pg+oSFuKDduSJHAzZ7LhOBX
	 8EWd8AjC4WpVK6vua4LseXyoDRzpEv7Jug2VbIqFP38u5OFpOhheuAlEKaasQZxezh
	 iS+y9il+U58hKMYQe+C9WoAja60inwmM1P4GuqlmjHfH8/riqYrKHbtbDD6qpMduJV
	 UnYUlEFVkiE6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D89CD605F8;
	Sun,  6 Dec 2026 09:56:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8D20158
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 09:56:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2322810AE
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 09:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQkCoy77AK8O for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 09:56:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BFED810AF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=cldlss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0OzebczJ
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9BFED810AF
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 09:56:46 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so353432366b.2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 01:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796551004; x=1797155804; darn=lists.osuosl.org;
 h=references:in-reply-to:cc:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
 b=0OzebczJAxBOrllA/qHQs5dSj4ZUTLQWkI6lAMOMD4DU5TK6YjpjAzNgm5ZcQkzVau
 wJCEktXQCZ918Y0zKnUTpHuULC3yrkkXhDYjMG+uXp2eqRGq86UGqM5vGrnaZwoLCqhs
 j83HpfGLYpZwdRlYVgyXN5vi5kW6B2Vvfn27Nx5rJ2s4IHQZyhb+TGisF9NqikG9x7rt
 NsyaTSunm1FhAu8+qkxQqlGrTFU4F7ZUmTp9HsnBMA/9DE7THcHWW3+iJwNvTCF409L3
 3Bt8SnjgTFPsmu+EbtiPwo+KzES3E0KeNRwD2iaA5DNScIIh80T0ScoEqsk0zeFAvFBQ
 in8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796551004; x=1797155804;
 h=references:in-reply-to:cc:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
 b=fT9ftgncI0aAyNVBckhGqAhfAqufLwSG89lKt2gQZ4LG0HspyQVUdNgjQwzUW8+ZGP
 ZUB7w+XV6p0rJlZ6DFDPzprW2TgPUlsL2tlFwHBEkLbv21hafNLkiD4yERu6VUN6XV9D
 55oEJctYB8EPdJIPlmkcBIGg75mVGJMg/lrxDaA9PgjauOGt/4pkIs9PKv2xN1TiKfaG
 2vzyvZ/wwF/TbGGEXSYjVecEkMxbeY6Wx+hfFnJgXgB0aEahrXSYfZze3T3HG5HIhn8r
 0VXuFVPBmuXWvT0gcb8H27M9Zsic4DaBYz+oVYD6Abp9+3ogSwK30/gUGAZ+k4h8h0qV
 JCBg==
X-Forwarded-Encrypted: i=1;
 AL+hErEoB+58P8v1fhuZHTrUXY4mjmkxU70QOtJ8eeMWwwExNNtH04TLqyYZ7mKwJT6tt6Zhr+BycgOrIXdyT9zBbu0=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/T7L1S7ntkbWiPR7vtIMob+h8KpPz9aP/lstRu/xWI33osCuJO
 i9HcS5PgBLE6h6owtz864YNSOEwrqWd46AeA3Zs67AMVAUpJkpXMUEyL
X-Gm-Gg: AZFdTZfEy77YVLT0zUePvP9i1vqPmCl7Ml2fDuYwp9OZGb5ptBED6u5m+7D3cEOc1N6
 7nqbvOOk8+YEkCg5vVqRMLvmhPe/nT7pOGUio5g2Plyp6fYjcGTXrTfQflBWXhHi9JqSIf1qzVv
 eyYpfof2267VkxsfLlQ8il67KWxd4weZ1ry2OUL7Gs7ohdlxzUvo2eEqh8HiRRzcJ1lotNWHw2a
 N0HgB+iSXO+/mpXDw9WFU/sZW3Gp72Pk5H/4sNnY/n+eBpy4d0Y93J9wScHXpgjkE/VDGU33BdF
 YZz+mC5fIRFhJ3gAdMxSb90jDlri6rgr7BjQfWLtorpCOKMTL6ga+d0L3WolCw8Zz9o8SYncc5s
 ZCUXnTYJ1LU8RNP4zPXJk11mrFl0byq8oQsQNUYHvFLi9arYbsY0ryMAmeg6XN3feIWeivQgp9v
 +7oEH9y/Txu0lPgSuTycbHWJAwAzYRgph1csgdLeoiIQ6GW8pNGR5F1Q7IioaPZmhOz4kdun+6o
 6Rd+vUH5w7Yqw/PQqM4OHOwfJsynuV9mTNRXiqp3Rg8BJt2GA4v/ySyEOHJZENqnXf7RLZphOod
 ipDb603THjeZPZn1ynu/
X-Received: by 2002:a17:907:969e:b0:c40:33d:f06f with SMTP id
 a640c23a62f3a-c526255977fmr451167266b.39.1796551004385; 
 Sun, 06 Dec 2026 01:56:44 -0800 (PST)
Received: from gmail.com ([79.137.174.228]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5536c7e210sm120699966b.73.2026.12.06.01.56.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 06 Dec 2026 01:56:43 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net] iavf: restore queues after failed VF reset
Date: Sun, 06 Dec 2026 12:56:18 +0300
Message-ID: <179655097811.61544.12479042302913018291.iavf-reply@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
In-Reply-To: <179637402858.3146.6755658258482535238@kernel.org>
References: <20261203083936.79920-1-cldlss@gmail.com>
 <179637402858.3146.6755658258482535238@kernel.org>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. I have prepared v2 with the following changes:

- Reconcile the current primary/UC/MC filters only on the registered
  recovery path, with address-list locking kept out of early disable_vf.
  Preserve pending DEL for acknowledged filters, cancel stale unsent ADD
  and rearm current additions even after a local ADD-send failure.
- Classify the complete current address set before any allocation can
  fail. Check primary/UC/MC preparation before allocating queue resources;
  an error leaves the adapter DOWN for the existing watchdog to retry.
- Retry an idle DOWN interface which retains IFF_UP, including a restart
  skipped before resume attaches it. Publish resume reset intent under
  RTNL and the netdev lock so finish-config cannot start queues ahead of it.
- Give partial traffic-IRQ request unwind one owner and skip unused
  vectors, so the shared queue-start path can be retried safely.
- Clarify that the old dev_close() path required administrative reopening;
  this change adds automatic restart after successful reinitialization.

The VLAN/cloud-filter lifetime issue and the missing address-list lock in
iavf_clear_mac_filters() also exist in the baseline. This patch remains
limited to queue recovery and its UC/MC replay, without promising complete
VLAN/ADq/FDIR restoration or changing the old close path.

The final source passes 39 source-extracted C checks on current-net and
the matching Ubuntu backport, including ASan/UBSan, plus the prior ten
finish-config checks. These use kernel API, PF and allocator stubs; they
do not prove real allocation-failure, early-probe or PM/locking behavior.
Current-net iavf builds pass under x86 allmodconfig and allyesconfig with
W=1 and -Werror for iavf_main.c. These are driver builds; the current net
kernel was not booted.

Hardware A/B of the final Ubuntu 7.0.0-38-generic backport passed: v2
recovered after one injected post-reset Admin Queue -53 while the baseline
remained without carrier for the 30-second observation window. IFF_UP was
preserved; normal ring-resize resets passed for both. The clean corrected
module then ran for 14h52m under normal traffic, with zero errors/drops
and no new iavf or kernel warning messages. Kernel networking selftests
and lockdep have not been run. The original PF reset trigger is unknown.

Test sources and lab-only hook:
https://github.com/alopintsev/iavf-recovery

pw-bot: cr
