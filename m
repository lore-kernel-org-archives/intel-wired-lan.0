Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5FA606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 01:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CRRFrpP8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsjsJrqm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CE5C60662;
	Sat, 19 Dec 2026 01:43:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xBwYbqAPpOvM; Sat, 19 Dec 2026 01:43:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F2B8D60681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797644602;
	b=Vm9gqp+h1eUWgkiv3Mlg2j9I3Jf0HNtDaLdxIQgiy8En4Cpmja0Z3crdKK74Fa9UyI27
	 ZWJOL0vWnmmngXlPy43XRZkERvUpIxS350HZYEUr9R14FbnknvRawXmilujJ4YN0nitdP
	 iAlfwslCaukxXdeGECw/vlGc2G5DhE2BhLea+OCDbDCVUHK+ttrUz/AST6utoCj8Cvhwv
	 5zz56F5abvksD6bso/wvj8wAGtWUuar85T5rQg+eugPht0gy+VFhKegL0nvA/QO3XaRrD
	 ewJJKmRs3SpSYyX3Pb0Kq1GS05ry/+bLh8A5jf8FgBdyu+qXORoljZ2OP8nIoAO66Fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797644602;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
	b=Fz4fTs9GJ2vEXGDljSc//1NSWcwvWM/CmTFBwzmolH3gnzRpP57qnFWfmmfTOivxtrBH
	 /vGQeomm4vGmrGZlPzFVDo2Kn63nctdvnZnocapeqHfgmMBbAgad1V81WWc2INly/iPqU
	 QDvwSUUeLAVOGKsusYI2/wkwq4znqNCS9B7DOINV9Bft3y+mlSWr4GbqJrQS92ujjaCrb
	 zOrhNlMRezFJKuN9RmV2mGWWlrWkzJieP7qbjeY9D1aRDLyOtPutOekL2rH5OGChb1Q2P
	 So9Y/ac7ghqPXtCutxPq4rwJ+WuDQUmukpcTG4n3fvIHHHeXbnV+yh6S+IXcaZuv5dA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsjsJrqm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797644602;
	bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CRRFrpP8DFm238IMsdYmV2lz84Z60svxWsKPK2y5K0ektlAcv0InhOrxdnArrvX/J
	 gEckRBNco1E1vizTWCQpxRLwNvJgjI0GvfLJKlKzuHoQJa6QnBPLEXCN+1TUvF+mI2
	 tlJqSbDzBvdEhTRrgMc3IZr45btZIx5Nn2jKwHBkgdrhANGSidK6TqGzNNcRMeyExg
	 e52V/ETbou1P69sPRG9SU5M6WFL9PdvaWgIXgsB9kQIbY3lq2a5z+9SYfo9JyuICFz
	 HEGnc8nXgbPJhKK6wyi9sxy0hKiXv6Phfm4KacO04p0njhlkeZCO/7TdgmUm2AtTzm
	 YzpNLmkQU6ZDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2B8D60681;
	Sat, 19 Dec 2026 01:43:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DBC896C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 01:43:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D93A9606BB
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 01:43:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RPNsIcTN2L91 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 01:43:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 335B5606A2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gsjsJrqm
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com
 [IPv6:2607:f8b0:4864:20::1333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 335B5606A2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 01:43:19 +0000 (UTC)
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so4190301eec.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797644599; x=1798249399; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
 b=gsjsJrqmpjrQP24uNHRTr2ilxEa2sVXfm4gd4KPbAvirrchECtBkqlesqN6p1yx7wz
 Z83WGkh2WuZcnZeMoQE1nNkMWEpM5cRyvMvCwb/vK5n16jKJ7i3B9SRpfYjlcwiG8afJ
 VpmqVYAMK3gv1LJ/JOz1NlcxHhB7mj1HfQMfA1cG6kg2yjPGMi9n/3M4Tz1Ju+AHGh6R
 Hntk+2YVLmc5zPER2DvbB32nZYGXWgK2DXN3jT9U8cogJl4RgqpUTFyU3gMK2MAdumdG
 nnQNGvInHSHibkOcoXFHCokFOlrPvzA+e7npOuaTYvHX9KiymDbNWpwQNZ4UD5Z+pV5Y
 S+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797644599; x=1798249399;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
 b=vR/XNDMN8LRvehmNLZlrUfU/wuLggwUxatehZiNpwVEhfHvDDGehtI2Og8hrkNQjLB
 z5HLId9YlzmVMksJ0KqumAT4ZWyerVq6nJ+gTeu1kpnVTZofWNFWlhoICw0bsflXbt1R
 ov7V3FXzcWI9PmMtH468f7rUr3XNKC07LyKjKOLoE9791FG1sc+cGJnJghreCQ6y9WpA
 0yL3UBrTRpi9fW4DFXLiiwy4H10FMTXkn/6qfWZSzxkZg1yIRfGQge4FiQOUFvkG1juI
 7WE9V8Q+yagQG811UiwWaFXcEO+7wl2Xn3aij7TKbwsHI4BpGreN+zmM86cRR3hMJP94
 Jn5A==
X-Gm-Message-State: AB4q+uEp/wksOw8LKfCmVtoH4PeD+Oe5jfTsF6rZ37iH5LSV+iMpfbDr
 D9blEeT0vr4yUPq04L/lLSELbMwFJWQgOED+Ib0643WW1Uj5M8aasnshpM51rO3Z
X-Gm-Gg: AZFdTZe7a7cAUKeHA75zeeuBRcqdz6Bony4xITawluQfGNs1KrbXD7sN3M8uyb0ApS0
 6C85DHWJons22nZivqBXN94cTUnMjnwm5px4TM30kW3VhKS2Q6+e2BpEJus9xKUqkTy1nelhfPj
 4BP/p3cC/Iemq7t+USjeMcIs/+2wLWrraR33pbnSjx6/INoH8CduoppLUARWAIB/MkuC8o1wXTa
 arhPVfSRshG1fB+B2UdCwokdDhm+jq0DCK/wYu89xIXo8X081T3x7FRzKAWmyd1eCpOAEqOogyi
 9dcX8GZ/EJWN74IA9cez7CL6vlc5E0it51tBYFUB/PFHl7OG1DxcR4AHogL9Xbm1Hucw+8eh9wl
 GxuSTyUvoa2gwk7I4/CLndmzn8t5RrSbWieqY7iqKR8PrEjRySLFVpkRIj3zk7ZvdK9awj17uxZ
 rdxzGTRGJjwCI8eHmcNVxBgMJmxBvhFiCmZ7ra39iVndZpGTr85roOVToeBwD2nN0yGhJR+Ly/l
 /Zjo5HvsLcLql245XQsnm1oMd9D8hym6NbDFi0QWVDNnw/OGXxAggJG32FQMDTkfi18BYghPJVH
 s+Cvk1rUgAfx7+RwqItj433B07Df1DQ2uDj4xghlIY+pZ8GFyq2p2nPhBjjCAjQh5idFzU5Cqyn
 v9t/3p6UWtqDZMZuX8/F1
X-Received: by 2002:a05:7300:8189:b0:38a:3963:e636 with SMTP id
 5a478bee46e88-38a9a33ef3dmr511596eec.9.1797644598636; 
 Fri, 18 Dec 2026 17:43:18 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm933402eec.17.2026.12.18.17.43.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:43:18 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sasha.neftin@intel.com, dima.ruinskiy@intel.com
Subject: Re: [PATCH iwl-net v2 1/2] igc: restore hw_addr on resume after a
 failed register read
Date: Sat, 19 Dec 2026 09:43:14 +0800
Message-ID: <20261219014314.3737816-1-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-264860@kernel.org>
References: <20261211012057.3209941-2-fxgsell@gmail.com>
 <sashiko-outbox-264860@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 sashiko-bot@kernel.org wrote:
> Can __igc_resume() re-attach a dead netdev if MMIO reads still return
> all-ones during resume?
[...]
> That leaves the dead interface attached with bogus link reports and Tx
> hangs, contrary to the commit message.

This is existing behaviour rather than something the patch introduces:
without it hw_addr stays NULL through resume, so every resume after a
detach ends with the netdev attached and dead. The patch fixes the case
where the device is reachable again after resume; when MMIO is still
broken, resume behaves as it did before.

The commit message overstates it, though: "the next register read
detaches it again" does not hold during resume, since the netdev is
already detached there and netif_device_attach() runs unconditionally
afterwards.

I left a check out to keep this minimal for -net. If you prefer, v3 can
fix the wording and bail out of __igc_resume() with -ENODEV when
hw_addr was cleared again after igc_reset(). Happy to do either.

Thanks,
François-Xavier
