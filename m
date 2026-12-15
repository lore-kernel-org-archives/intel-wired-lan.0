Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08ABE606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aj1dfhKT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiY6Od/O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D893860D94;
	Tue, 15 Dec 2026 19:34:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z_YB-xFwUcbf; Tue, 15 Dec 2026 19:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 280E160D99
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363297;
	b=WcUDvPe9NrXuAg4Fix0Yf0jfKs8NKcA+WBmYr03TfjqoxmIvRe9bB56C/zOYOL8TK+G2
	 KuDRTSOFNoYyNAeF0qZ4T5YfYp/zgWNcT/caYF5bJSFszdzdgvp17MRP0eqEGmtsOyzlx
	 4j2iCOruBwCqqGP2PC+p9//m9QIl/AoSHXVE7ve2YGQVGVwVbXj9MWhaEx++s9o9PXvbx
	 5RGb/gt1Z3HdLIIfxEGu7TV51Sb1ErgCEhP8G/XzJWM/xv348kLqwKFdANbMTPNP8b5hE
	 jHOrHGzgjQQMFbv4VJoh5b6eLdb/WGEIYqy9QjVUO+1KTjVPJ7aq1xc6CN0XrO4+lgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=UOfRuoC6wTZFHr7dyjcgOJLARBR8O+9t2c60YWraluI=;
	b=HUA3vOyiW/bNa9WQ6ddjeWQRsdqgbuXUbEF++1h+oISaAG4Z4lGbqxbQJNcejPPvg+o/
	 qWEeMLLgkPatQHZSPJV6yIxpnIAHPzrpwMc/6JBX78wV9sHbGd/2jLLFlYyZuJHaWWh2p
	 A3eEatyH2CH/HHdX/8xoqfTP+g+5YMb0A1C4+vS8b+ttRYZx7hdRdD7te2x/ZUHzY5XeR
	 Nl9qSlWrr5D0ba/QG+2Qi5Cyckt5QmaW0b2a5LIXX2P/KgkzXhU1Jef9MzsmUzl1A8qRP
	 rc9K/yYO5yn+d2hnElOxjKyWaSVNT5UKKt1qH9Fr9i2SJzN1eMVNxOPmApljiqImlnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EiY6Od/O";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363297;
	bh=UOfRuoC6wTZFHr7dyjcgOJLARBR8O+9t2c60YWraluI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=aj1dfhKT9Xh8ZIqMhwvIwv5iG2bxh5lAiydO7k1zLOrWfHPLNWwSzGhzCfUZ37J2b
	 RDMC/NJKmnNixwNZJpHD83Kr9VjvzPObWOCz1Tgt0Vpb2AIMxk3H0r1dnB7QRtRJ73
	 JG6SDD5bwHEsCz+/iy7eeKHGkmNRij/YxqSgPEYhvUgYGL4DaKtwvT82k4xEXMJN69
	 NJCxI30EKO2pgHr+bmHqtQHBws9ztbHq6jgJ4elzsL5ssbEHcsLxpvRtStOEw3MwAA
	 kW49bJDjji2D3z60hXZsM7US7iCHFp4k9VebyLj3UA8peLYXQW83sdMbv7sRVNwHKD
	 gp5OKYcH+Oa9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 280E160D99;
	Tue, 15 Dec 2026 19:34:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CA79B1BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AFDE660D99
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JAIS-tFke8-H for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC22760D94
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=EiY6Od/O
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC22760D94
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0EE7D44DB8;
 Tue, 15 Dec 2026 19:34:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D291F1F00936;
 Tue, 15 Dec 2026 19:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363293;
 bh=UOfRuoC6wTZFHr7dyjcgOJLARBR8O+9t2c60YWraluI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EiY6Od/Oe4zY4nKDCmagu7/vv74Ikw5EfgTUqUqju2kE3+eJbsvQPeKzEyxgDi6jm
 2MsetGFSSYo/3H1U5yS7YiFu3eerOW3aZO9TPofsiRCEhHor+WdX4j2EdqOQfgN2EV
 R/2GR4j6R7p40YX5ALm+BQ8l1q3XdMhF1ciOQ7PaOgs3C4Fnda9UoyIJz/FmqSERDT
 7UIVHO6lGFjtpmp6oxYsd8aJCPIzOO2GkXUX1SCZL6DGtmivcnw2l01kAVc0po+8lL
 zSu6lgYR/FGzo5HtPbBuAWVkad2JXNbulOGm9+AzBB4EbMe3TXUT9PoPUI3IfrAMHd
 4N2ePEbZ7nE1Q==
Message-ID: <sashiko-outbox-271343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 12/13] ice: re-introduce
 ice_dealloc_flow_entry() helper
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-13-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-13-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:34:53 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: commit message describes three-call free sequence as
  four-call
--

commit 63a738a0175167d5849ad88e343610879a7fadee
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: re-introduce ice_dealloc_flow_entry() helper

This commit re-introduces the ice_dealloc_flow_entry() helper to deduplicate
freeing struct ice_flow_entry and its entry and acts buffers across four ca=
ll
sites in ice_flow.c.

> ice_flow_rem_entry_sync(), ice_flow_acl_add_scen_entry_sync(),
> ice_flow_add_entry() and ice_flow_free_prof_entries() each open-code
> the same four-call free sequence for struct ice_flow_entry.

[Severity: Low]
Should "four-call" be "three-call" here?  ice_dealloc_flow_entry() and
each of the four call sites perform three free calls: kfree(entry->entry),
kfree(entry->acts), and devm_kfree(ice_hw_to_dev(hw), entry).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D12
