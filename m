Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E13B606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 12:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6NFH50Zt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POpItebd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19EDB405FB;
	Wed,  2 Dec 2026 12:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dNpJjJ_l5T3s; Wed,  2 Dec 2026 12:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 798C7405A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796216076;
	b=TrIVt8rMXj1KptR/VIozK3+LsQRHnw6KiE0wUNM6GqBCnGf/3DYPsBSmNRoB5UkkX7m+
	 mcfldWnOMl64cKp521QQpcflqovxkLvuaYJUsGPdjs0S6lmCi7sXBSz8031K11J60hmdv
	 r57jl9XZEd1ny4och9u+tQFfb/rmR0z3pBBXZjFmVFy0nxy0KTIOugYU3QWT+PupDFiZW
	 PiVVDIvtWjtFY676xwivRx7K2E4n7Ev4muVL4IXZYuHVT1u+buSO8bJzoMKrS69c6F7PR
	 34ZRKvHzMEqUwHM2SU+StcGu8J75BXS1utxhN/R3b3I4rSwvudm0nOn/ya9kt9LJ8yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796216076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=WrhrtDCgzeM/QF9Mtkwomt2FaLlhs3yPRYXVoMgmBrlytEwK1vum3XVgcnvbxMPzlujQ
	 tsrEfYgqqHLqQaLQXQIh1GsR+dXXHdk4snfRor4RLuEhX1JZV9hrE/rucs1kXdqWHK9ew
	 3hr+jGl+GDuclKYXGF9Bl2qX3Mj3qbSgmTqTN8YKJWCbI83lNKJY6/FZ5XQAUZ4f3TPlj
	 4pgCPMZUYkGMlDOR8ne3ImTzfhILvY2yrG/WzgBRhTcoce6WyqF1jyESnCwvVFb/WYwek
	 RzWSk8Qv6COi0AWyfmgUVLCqv4/T+eDfbTSm6o9fmuUBO3ZPTy98ayukEHPiMYOtGaw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POpItebd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796216076;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6NFH50ZtnpDJleU06KQNFp/Xfd4Q7IKZvLz5mbU6VJI6SGpiXBYvRZQXwotxCW7VH
	 iqCKL+Ws4KOoRewEe7r69xz638Z2MRqMXkXKEaAjSmmfcQPuPCnOnv5WH0Y7bRrNew
	 H8qugcmqM9WW+Ym6kPIIoI3Y5VQUWGEVGNYBGteMvPusYCZgHQ2eQHWz/69P05Vom6
	 KdXzZbpu1z73hCJo8glutnxqDl+TBPuK/EptywM9JbmRG7sKBYHzhr7pRblR3iARv1
	 NeALy2X+AWiulRSqAqSqE4pdkrtT3wNa15yOcu3a7LVHlUSvHND3MDNAocFRFquYkk
	 vcByMYzHcNo7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 798C7405A2;
	Wed,  2 Dec 2026 12:54:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5502F158
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:54:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3B949405A2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:54:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id woNYyaEmIUFK for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 12:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B72F4055F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=POpItebd
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4B72F4055F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:54:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6DE9161198;
 Wed,  2 Dec 2026 12:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C701F00893;
 Wed,  2 Dec 2026 12:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796216071;
 bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=POpItebdbpOhXuP6K4S9NdPrXHygbh/5ucR/ijyuT9cgeZ730+SNC50SluxYxv6iR
 1ef/T2OHnf5JKLeQ0ZTfJeZVqvAs1fEPiOYVoX23Eqvfwdz6v4Hz1UYdQQsEPzEhx0
 EU7G/w3PQeVR/I540DNFBfiHuDDj6dAa2S9DyucOKD6ed6YcWSwlvyI+l7JTb+Cx6/
 aV31N0Ssk3x4a6ZeN09NLSZIeCpNfiZI0LQwm4qAcAJRhALCSS7/PsVFyhMOpGLyc0
 Vpgghv6ekM4kjngckEe5hd8nkyBQ3XYgwQ5PCXNmfr30fWvCzuJrWM5vJx9dCQmiQ/
 Jw+HKouRC766Q==
From: netdev-bot+sinfo@kernel.org
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 Petr Oros <poros@redhat.com>
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
Date: Wed, 02 Dec 2026 12:54:29 +0000
Message-ID: <179621606997.3305.9895859089789760409@kernel.org>
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
Auto-Submitted: auto-generated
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
