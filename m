Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0E1606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 18:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ULZaqpfG;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZetpZqcu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4758C40AD6;
	Thu, 10 Dec 2026 18:28:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tTgvlM-AGJaG; Thu, 10 Dec 2026 18:28:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C6F240AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796927318;
	b=MD40xtGGFmZibtpU20YYrhyc7tYbeJy2VTHdsoCWW9chdG0W36rvVx8qDUVKeY2+4BuY
	 WbdW1Ws/7xNpzVWjyjeNoNZxvudHi9z/yS7SbxRQGvBevboQ+iEOQzmUJl/pSvbEIZ5xQ
	 bRQL7bheR2LlZTZdPtbFdWayBdblI1LN5s/cjZK/5V97epD2WPC42t6qinBHcGD9mkDYe
	 uB8HTD6igshAAj2uyPCuARSM9cLyXthccpfkmfIzIXOytssQRw7mzj9KimP/8qHuHHPH/
	 Sn8Zge/qDYislVwg0qSgad9LokNF87zsxYWFqylgyDERxEfLSDMYnzZ+RFP79eA9XNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796927318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
	b=esSWuZag3q4mXgSlSNwruPiAXYGOlCNcdw/hSlGJjrT/Jl6Ly5U4HPycygyl2+yJAIUL
	 U4malnAI+/k4Ocevyc3o1VRI/R/a0HlamajYud9VZFNV7C37F2zVKf0UoOKJmsaL5CvmN
	 OmtUR5nvG0jPSSK2E66aFoVsQV9Tr6zE3a8zPYPEHVpXZe5qYeqf8Vw1oBbUmm29iKf4y
	 FH/+a+Q3mmMcv7ZLs3CVjk97XU35NXw5bwclbgUfJtMdS8p43xqQB9u5kHACIUw4GA/ax
	 ddMZV6xvmq7EmmZSIXIPb/ZZGkPs0KorucBqItt6KbyaYwwvX9ZvoKK6EMRXZs9G93A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZetpZqcu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796927318;
	bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ULZaqpfGUkQYxRx5E+DgqFohS3jRLLRR9JHqo4fhU8AYKNGLKqK61fvjAjPLwoTrz
	 7CvjzWcZ0wOLOkFT/aKPz0de2OD+Wy+6XuxTg82kbXv6KHjuJPJGCfpVjz0g+8/tU6
	 HU7bDluuIjBbeYq8yOgRa0yljwOJ1OJXHY+CCch+5eGxFbDyIZk3t/Rp9qpcPnizrj
	 unQZaAQcqi3OEk+LHC5BjgzGIyW6xUT9vqqU6Uv1Q6JLxrqrMbxm8kn4xG3+DNGK/p
	 9jj6y3UEW5qy7/Xrn/0Ng43H3M/dET4yOrlbqEa2Zc9sMn5UvRL9nee35NwLmzSMN+
	 3Dza0XGFwijeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C6F240AEB;
	Thu, 10 Dec 2026 18:28:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FB4136A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 18:28:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0555A40AC6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 18:28:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MKiVzvLhrwQF for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 18:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 01F9040AB2
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com;
 envelope-from=omar@blockcast.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=blockcast.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=blockcast.net header.i=@blockcast.net
 header.a=rsa-sha256 header.s=google header.b=ZetpZqcu
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com
 [IPv6:2607:f8b0:4864:20::1136])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 01F9040AB2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 18:28:34 +0000 (UTC)
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b3402105b9so768287b3.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=blockcast.net; s=google; t=1796927313; x=1797532113; darn=lists.osuosl.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
 b=ZetpZqcunWQhsM+raVhuaFXGZgkNjRe2DAkTxlZB1WUgohzjomrrC7c1rOZIi5J+5U
 MpiJswpyoFwc/UCHr/42L552qMBiETrNSGl89krW3HbaaRnXT5sOEgUg70vY4JbN+jSj
 tGzl5NFII3oJEqE51jW3GUxx6rOAVJ3lr3aO3VcMqv0gfzK8LquvLwnpYAjztjkm90z+
 yGBFB9nQNa7QBoXag1+Pc3saHvIypese3oW32+/Vgw7Kqvft5WjMp2IbjNtScrPrIXb0
 yP67gmGh3k1usQj7nZsbHShzD/ITIkAs75EztnYZ7Sk+fcxsYVrAhavQ8iFmhCY0xvDQ
 GJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796927313; x=1797532113;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
 b=iUCHTcTTnF8pxmXdZ/qLxavf/EBBkWEnNIxgML3FA5Fqhj/DvnERL9iOvCRmkFp6TT
 VOpdq5iTmHqejwhZL8GxOeLnHXMHb7pLpxaeptnY8QBtILK3kybvdQTm21BBAH/ZgWAf
 9cYH1oBxgsLJhSzbuSDruIy+BtY+LtzFPrqgwB5oS4Dvxt6clGHyk8Sczr7VsWzGO+lB
 x1Qp7m51+nxta15qyXbdeAN0J23MT500tLn3+TZPyLo1M0LOUtAnWyXD1Y1TB/rV1f51
 ljqK+7qeZiybevTgVaMl1139hcdOwS3VHUBz1x52s9Vh6WKiHOPm750e65ewJuhV/+ve
 axOw==
X-Forwarded-Encrypted: i=1;
 AL+hErG8Cory5JyTevFUsYY9s5093rXUKmHDEcZUsu0Unr+Cz6nB/Zr8E7IlGBtJSsu19vj5VyQM9ZngcCYjyF5mHE8=@lists.osuosl.org
X-Gm-Message-State: APuU4Z9yoRlLveKfrBhCn/P/rY4I9F6zq3MVKW6jb+NYuVmzuU6Wntxf
 I+44zq/fOesuxvtkRo6wiECBNhDNuVs067iUvsLhUhDRuWu9rF/IoaoNXRUvKh9q0LkEbHQLvAV
 fbx6vBaqk/sCDwcO4qTwcT82PsluqBSGphBz0PH54TQ==
X-Gm-Gg: AZFdTZdakAThXR/smEeMZd7V5QriVqMDmRkahwTfUUxG0OtBAkIVYob4ND6hF/oWL8P
 h7X/uGxjiSqllVUcz2QSjMwWsxqx6EwUcmwv1Y28wJYr698krgH2s6IpAqwjHZ3aBm3hI/62Ffb
 sWqrtQfSKTow6TrD2+UDHRwAryZ2QW1m+HuVZ+yegt42Gdjha9/+G+bWjr4KJ9sXW05DcdSD16I
 /z42Ys+ramtvXXPrWfZFIpgV6dOMNttwGExUv9Dw1FJCrm4sGScu26RNExf57uVHOcANMctFgSe
 s6FOE+9BQxMJiZSTbvWIsdwJbo+qesQWdRPpE50R//31jyPdcSTkf4bWL4UR0a5LdF3OSrf49/W
 Vb6yMtlih/kUN7pUt3hNMj+PpmTlDlaXxNL3qdTsfFfd95XNUUuTEpmzNvmxWEnNUU8hu5EeIwn
 W1N1elF7MBHfvZlGko0pXF2svVZBN5wFIq6sPTQ4n7jiPIaDnHSaOsNlkxvoQ+n/CcfUgEMS2na
 xWf38bGJB++rHss+Spq7G3oEBbLfw==
X-Received: by 2002:a05:690c:7442:b0:8b5:9561:c874 with SMTP id
 00721157ae682-8b735af1e1amr28078987b3.59.1796927313236; Thu, 10 Dec 2026
 10:28:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261201003458.3731956-1-antonio@mandelbit.com>
In-Reply-To: <20261201003458.3731956-1-antonio@mandelbit.com>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 10 Dec 2026 10:28:21 -0800
X-Gm-Features: Aa3M54pFwtAX26TbWqBnid-aVugqNx5dplBqrMUVqSTi3uytjptWxHKfQIgpxqk
Message-ID: <CAEx2XGz_Us1PAX61ikuw74UYXh=5rG+mQYUy8yVN5d746zJbnw@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/9] amt: relay replication offload provider
 contract (RFC, not for merge, seeking a provider)
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Taehee Yoo <ap420073@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 michael.chan@broadcom.com, pavan.chebbi@broadcom.com, saeedm@nvidia.com, 
 leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com, 
 sgoutham@marvell.com, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, 
 Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 01:34:47 +0100, Antonio Quartulli wrote:
> I'd shrink it to "member added/removed" notifications plus an
> offloaded state, and leave retry and capacity decisions to the driver

Agreed, and thank you for building it. I checked your points against
the branch: all held, in whole or in part.

v2 will be rebased on net-next once the amt series it depends on
(limits and IPv6 respins, on the list) have applied, so that NIPA and
Sashiko can review it. It will:

- put an ops pointer in struct net_device, no registry: bind, unbind,
  member_add, member_del and xmit (consumed or fallback);
- drop epochs, generations, op_timeout_ms, the op budget, the ENOSPC
  hysteresis, replay, ingress and the punt rule;
- go netlink only: NLA_POLICY_MAX on the mode, read-only state, counters
  in IFLA_STATS_LINK_XSTATS and OFFLOAD_XSTATS, health in the driver's
  devlink, no sysfs or module parameters, with the rt-link.yaml entry
  for amt as a separate first patch;
- move the selftest to drivers/net/netdevsim with lib.sh and YNL, and
  KUnit to its own file. The AMT=y, KUNIT=m link failure is only in v1,
  not in the posted series.

One part is still more than you asked for. So that a joining gateway
is not left without traffic, amt serves a group in software while a
member change is queued, which needs a small relay-owned object per
(family, group) and a bounded per-relay event queue. Is that too much
for the core?

> Please explain in the cover letter why neither fits.

I will. v1's claim that nothing models one-to-N replication was wrong:
TC flower with N tunnel_key and mirred does it, and so does the VXLAN
MDB for VXLAN. What they do not model is membership learned in-band from
IGMPv3/MLDv2 inside authenticated Membership Updates and expiring on a
timer. Only that is fundamental, and I will say what building on flower
would cost.

Two questions, since there is no real driver yet:

- amt has no changelink, so switching a relay to offload recreates it
  and drops its tunnels. Acceptable for v1?
- For a stream_dev that is a VLAN, bond or macvlan over the capable
  port: forward the ops pointer, walk the lower devices, or no offload
  in v1?


--
Omar
