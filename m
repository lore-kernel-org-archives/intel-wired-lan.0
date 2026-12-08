Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BCE606A32F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 14:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=f9STJcmU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI4kLwQy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B138D40597;
	Tue,  8 Dec 2026 14:21:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YcD8hVhPvRBQ; Tue,  8 Dec 2026 14:21:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C480440568
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796739676;
	b=ZxMaRM4v7tKkUfRd3/jX/SROitsxaOmgcsJWaQPo1UPXzCsAKoSvOlmA26gIklNpIxas
	 kcWgtVhE2mzqtNo15XX6Cjfd4CQmberv03u+S7oInZ2PSFBp0DZubEi1IuBUVO+pP36t7
	 cGlTJg/fCtJ5+x1NDWsHa6Dr+lwb9w4jDLQx27Mhw814jQgUrLWM4SCI1+dCDpYDJ1RUl
	 Tx+8OYaH2kHqITKKVjUwKZCt0mUovwUx/yzS1Pmka6QVru5Yz8Ob3BUaYHOloN2KlsRx3
	 YxEwejoBBvMGxd7X53pN0H5lerA+JfbwAk8hZ8PvEKglJYjiziqKcqnIPM0AhjEXptA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796739676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Cc:In-Reply-To:References:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
	b=nADhKdnmdRJwe1h9bOnp42q3iLNkguwzoH36sQD8Zp+R9xkGSZJhneoxs2GomCSB+qaT
	 T02jSme4bFgtsFsZRc3AeT5sjZCsuARnRY2DU18p9+LWjNuNZ9Kdm8Z5vZqKziEtVcXYs
	 fGYveqpKI94gWYdE3cmnAunK//2eDclIvr+ZIcARt0LT5q67WVrPERMB7KiwzekQ9YXw4
	 gW/U0zsvhzX3B+WALwOHg3g3Etc/aAQQZxPwjrCjnq/vfbTcWK/Fh2dYYHaCsxKeDxU+f
	 /JcRwdKsItvcOjHbLNFOfD4A537hDrV6oFG6rJMPPyQfOH/GkZPukGrzMlq/rKH4rZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796739676;
	bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
	h=From:To:Subject:Date:Cc:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f9STJcmUexwkM2Jjf7pzmpnP4x+PmWRT3MOXtWQq1YDNAZpN19uOLz7pvOiLNRA8b
	 Sc738CHOx1kLCruQXmNcuzRm8sWko6Hx+0eceTkk70ycV3OwRZ3ilEk6UZZrCmcGCL
	 OTkIvPVOjzEEgqyOY3SI9P0lQlt8W5wAKN5AUIctaGts9wpCHeepVoAr0eplGVKxzg
	 bDMzdt6JYa+Wf51ROOxKfWPAFvzGdnUa9ydmEUOL5S/3nOi87yb/ETuZyzBXU64o3M
	 i2sK/tK8XIMhSnPujbo1SzFJ10rSHn8N8xs1kU06PvITVRi9KrNGl+qKAqp1qe3OhZ
	 tZ+vrpnSb7TEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C480440568;
	Tue,  8 Dec 2026 14:21:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C12E22FF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:21:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B34D660685
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:21:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XhxHk1F4SJFz for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 14:21:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7776560677
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=cldlss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UI4kLwQy
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7776560677
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:21:14 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c55429585ecso147515766b.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 06:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796739672; x=1797344472; darn=lists.osuosl.org;
 h=references:in-reply-to:cc:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
 b=UI4kLwQym7wl4cpfpRPa21TRuaVPhHf1kN/Tcko2Ami7vxbUmI+xYO7Q3HT4oH6qDl
 Mj/4/B9LIxhaQyuRVtaTxexZxE8YQisvR6UwYwF9xqdNrbkxeO960VoCrpQaGfiZHYRF
 aOXIWtSsIAvaU5usxR+1GJbxZlrAfcPTwIwFvMUGs6mZ3JUj6HO6WUbcI6k2Op6iTKza
 i/M1Iqi9lW133o8QgCPnuVI3q0uPoZK1yCtmoIpDLHLrNVsvZ6KqKq/9jnP/PHMXTO6B
 5+noUGny4Am3Mecr8PgQw7MuzrnTKTDEguIgPmnnIK3jnTbKsHp/JfkPdAkNvAyIQ1gC
 nGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796739672; x=1797344472;
 h=references:in-reply-to:cc:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
 b=YdlCmFdOylXUMgLr6acHOhWdI0/Q49qh6cz+B8tiLvJuibE1pEE6NhEvyv0SEQOwYV
 7cPetQOpzLcrX7qBQD2mNqcZLc8StZD5RD9h62QmkYZHHBdQacUyBr478eQWa1uKAbww
 guwFmCvK/ED+1RVbRj+c2CkIacMR05amn05WcyWLY+IwysU9FZiX0uoV562p/0nX781s
 Sm/bTdHXCOwpnNNJgoTIetawiC8/5oflBYw1Yf+QxtJ73vilDj+CcDG6Bfwejdp7mozt
 oieM6DQ22hYojgH6hUx+MN5pqs51xp5u2c/PJHSfPjelDYkWBBiMA6AWRdiJr5tZb6uU
 7BLw==
X-Gm-Message-State: APuU4Z+u44i/8Bu4KTAJtT3LNWl8CE8YN29kT2Hs6hST3lpjy8OVJAZY
 Nb+y7QVCpVJaPVfsV3DDOww7tey+e/Ap+vOHXUluiqHQJfLsh8/z809v6bhliqFCwS8=
X-Gm-Gg: AZFdTZeHs20U+tVaW4rTlWWcwd6iqKB92cOTdp8tqoKS+k1zxStaRjhBQq+f3G+NJte
 6vlvc/8xy9VWsUmdH3P6orMcHP/w3gDDTteHuSEzOOs2rpRfq+npEZckNoZA8qkK0a7uvPzF/x/
 bFCYKN7FimJn/jPk+V0WRqqIS6jvC3TGkZOS/em6mdQ5EfbxS0nB4eMWb9zM8J1THzEWtLW3VPw
 MbsDBRct9J9oklzhvIHx9l+RqvBqDpAbJNThihispLhQ4rmX4xaWzTtCn71QrqE7WQolYj5zW45
 mZNK67NbFEaE/Az7pnqs8rOr8ADgoiovkOptGboNb0hjZheM+5Vj7jUOOfa+Xr0LIRgrMsN4MHP
 9U5BOTKWIXsDt4X7B6gwj4AyFjw0QmjVINrGs4q04aGwCFjVVCRqNhVgfcmYPkv3kRBe8RQNf1c
 rodb8Nx5F2GVKeQm72GXWgevgQmaMIuUaON1ZKxMvPcvZrW1fzk2pKESb3WF5pPxvS577ctLahf
 FUqRlakpM2pfStKXn4F3Vrg6EtLL0dUEP7AqP0pCXgK6KaQF9cS8A1k99YTwsvLAOVpjZSsDuSP
 h2EJJDSdD/ytyUVZaUw3
X-Received: by 2002:a17:906:c109:b0:c52:4eb6:3a7b with SMTP id
 a640c23a62f3a-c52624d33camr891736466b.24.1796739672122; 
 Tue, 08 Dec 2026 06:21:12 -0800 (PST)
Received: from gmail.com ([79.137.174.228]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c556503e637sm176545466b.14.2026.12.08.06.21.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 06:21:11 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net v2] iavf: restore queues after failed VF reset
Date: Tue, 08 Dec 2026 17:20:58 +0300
Message-ID: <179673965847.30703.13645377816078953379.iavf-reply@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <sashiko-outbox-253743@kernel.org>
References: <179655097810.61544.14647861531102693295.iavf-v2@gmail.com>
 <sashiko-outbox-253743@kernel.org>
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for the review. I have prepared v3 with the following changes.

Retained current filters now get their primary type from the current
hardware MAC. Recovery preserves pending deletes and replays pending
additions without rearming acknowledged entries, avoiding the ICE quota
check on redundant ADDs. Locally unsent ADD batches remain pending
across later ACKs; pending-delete entries are excluded from ADD
requests.

Queue restart waits for GET_CONFIG and extended-capability negotiation.
The DOWN watchdog checks device presence and reset/communication state
before scheduling recovery. Statistics requests may pass these gates so
monitoring cannot indefinitely block queue recovery.

On persistent queue-start failures, automatic retries remain enabled at
the existing idle watchdog interval. I rate-limited the restart and ADD
send error messages and paced failed split-batch ADD retries through
that idle delay. This does not impose a retry cap or exponential
backoff: allocation/IRQ failures can still cause periodic work under
RTNL. I kept automatic recovery rather than permanently stopping after a
fixed count.

The shared start path also leaves partial IRQ unwind to the request
helper, skips unused vectors, and detaches acquired vectors' NAPI IRQ
metadata before freeing them. This avoids duplicate IRQ frees and stale
affinity restoration on retry. Early probe failures avoid address-list
locking, and resume publishes reset intent under the existing locks.

Final driver-only allmodconfig and allyesconfig builds passed with W=1
and -Werror on changed objects, without driver warnings. The final
native net kernel was not fully relinked or booted. The ASan/UBSan
checks cover 63 MAC/retry cases, 10 finish-config cases, and two
source-extracted regressions that pass on baseline, fail on an
intermediate draft, and pass after the corrections. Their bounded stubs
do not test live IRQ/DMA/concurrency.

A matching Ubuntu 7.0.0-38-generic backport passed a hardware A/B on 8
December: after one post-reset init_adminq() -53, v3 recovered carrier
and IPv6 with IFF_UP preserved; baseline had no carrier throughout the
30-second observation. Normal ring-resize resets passed on both. This
backport retains its older void/asynchronous ADD transport semantics.
The new MAC/IRQ regression cases were tested locally, not injected into
hardware. The original PF reset trigger remains unknown.

A follow-up check about 63 minutes after the A/B completion confirmed
that the same clean module remained loaded, carrier was up and RX/TX
counters were increasing. Error/drop counters were zero, and the kernel
journal had no new entries since A/B completion. This was a follow-up
snapshot and journal check, not continuous availability testing.

The v3 patch and validation record are available here:
https://github.com/alopintsev/iavf-recovery/tree/main/patches/v3
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v3.md

Developed with AI assistance (Codex).

Alexander
