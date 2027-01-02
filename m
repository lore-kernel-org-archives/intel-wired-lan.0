Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB8F606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 08:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pOwT9MDx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAOrsHkb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C018405B0;
	Sat,  2 Jan 2027 08:44:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yEjnWemd1BOM; Sat,  2 Jan 2027 08:44:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 747DB405B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798879460;
	b=FBwFwPXNfx1ITu81PhUfh1PRQ3+2nxiY9ruw/imH6A+gLJ+WHDhBYm2VEK2blJWm6YeX
	 U6v6DODvsXyhXE75bW+21VZ5UBR73O4MDfTyU582LL79Ke3ths/QKFMdN9oj2Dk1IAjH6
	 /1QC+FZsk1jhZKf6FenPA3dmz/YdU/iuZwPlDkYv1IblLyEqiKZ2yqBVs335POuEJe/ps
	 6pmwcYgfqIE7GVJPQ5OdVQZxpeJXH2rAxxtHJWHbF9/+es74FaQXMLKW/idUK49paJukY
	 Ciev5MB50isPGnQv09xkno882LzUd/pgjigBLw+a9CGMXVCyxEgkRF3b6dykRQ7Ruwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798879460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=oEViVe7/7UaBIbUS7jnI2kPB9W8XW2JjKLOb2CS0nSE=;
	b=tfbE4K6586J6ncjzOznNjmiQpMdeHrSUR3dywo4Jq7f39iYoJFZeC3XFnsIBU6i2agpD
	 5vaJr5hwVJsvxdHrPVmUW8E9/Wu/HtJ4e0Ie6zA7uLhFWzunE1m9h1TZ0M/RD0EFDBOFR
	 P2BxzrnplFnBvb0LbraKXodgUjrqEm3856pjhS4bAttLmWA9gOiWe7BLKe5sN9DUydoAt
	 mfIz7J+4OjZDJViZeAx1uMQu5I2vDM8w+dvpT7qBTSFDmu7bgAoWfMPnM8Ik7+hlGnRuD
	 8z0CbBn2jL4na8mQcS5JmuYuV2m5zre0ibC31HtLckO1O8ndO3RrU3GfD7GhU8UdKGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798879460;
	bh=oEViVe7/7UaBIbUS7jnI2kPB9W8XW2JjKLOb2CS0nSE=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pOwT9MDxd/WH+ZTyZq1STsfnO3GBYm0pQiL7l1b0Tb8S5GmeQgmkKQgYbxUPVLkN/
	 CiF4moLiwlXmfipZ2Fv76Jvlb1zyKgWC0Iltstx5JmA8XWFj1hqJL5DpqbeLgoXgCB
	 kAWvPAlD7mMcdZJ+PWGXC8+H9Fk/7n4c2OSlhOVL97d4B6iX4a1ceENCBPurlPCmUX
	 7zeKpTqhifF/KAk9mknnj65kxD8uftJsiUG/35ltGFU2ddmfgNCzrdpVgAzOpzOzGO
	 57oPu+s57ot8Nwi0mdRptpWSPyHYSoPOzpQuswYlhfmCiLmajOUUhSt7pUK5PHZqfy
	 istSANZFvFuLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 747DB405B8;
	Sat,  2 Jan 2027 08:44:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DBE36D7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:44:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD9FC6061F
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:44:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qBywxYkgDeAZ for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 08:44:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 101EB605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nAOrsHkb
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 101EB605D2
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:44:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2325541FE4;
 Sat,  2 Jan 2027 08:44:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DC41F000C4;
 Sat,  2 Jan 2027 08:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798879458;
 bh=oEViVe7/7UaBIbUS7jnI2kPB9W8XW2JjKLOb2CS0nSE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nAOrsHkbdFk3hhAGW3Mp1aJQpwKqUl5VarvmHUoOg4Suv954Ad6Do04refrAC5DBx
 nua5JgLgNVS/Y9pLrl1gf0zs2FqERfDXI7h5Sc6I2tJryJ+jRd7p9+bt1P8Ig+KBkJ
 1TfGsilqhQdAkBZmaOsrR4D9cFswkKrxiouw5dyjKWGelCNDsQbw6SgegSzo/PUPQC
 +WtVLyUezB+W1HEfu8s0t7ccCLg4G/1yaZ4lwpKaMen77yTJjUHB4Jecywxpxke5TG
 WVTmTBXhI9lt4Gfj+Y9uVgLIctCRXe/kqNTDcJZcJGKxv1mAK9vuzU5b8RU55UuD9z
 oX1fqFo+3Er2A==
Message-ID: <sashiko-outbox-295263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next] igb: Deduplicate PCI state restoration on resume
To: "Lukas Wunner" <lukas@wunner.de>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <dc5ca30e9700d3758a141b5d1434d7cf5efdf5da.1798877416.git.lukas@wunner.de>
References: <dc5ca30e9700d3758a141b5d1434d7cf5efdf5da.1798877416.git.lukas@wunner.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 08:44:17 +0000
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: commit message misattributes suspend pci_save_state()
  removal
--

commit 3b4a5c5ea9d136908cbe75cf2d35676210e7fd54
Author: Lukas Wunner <lukas@wunner.de>

igb: Deduplicate PCI state restoration on resume

This commit removes pci_set_power_state() and pci_restore_state() calls
from __igb_resume().

> Commit 1fb3a7a75e2e ("igb: Fix an issue that PME is not enabled during
> runtime suspend") removed the invocation of pci_save_state() from the
> igb driver's suspend code path.  This tells the PCI core that it (and
> not the driver) is responsible for saving and restoring state.
>
> The commit neglected to also remove the accompanying invocation of
> pci_set_power_state().  This was later made up for by commit
> dabb8338be53 ("igb: Fix WARN_ONCE on runtime suspend").
>
> The commit further neglected to remove calls to pci_restore_state() and
> pci_set_power_state() from the resume code paths.

[Severity: Low]
Is this history accurate about commit 1fb3a7a75e2e ("igb: Fix an issue
that PME is not enabled during runtime suspend")?

Commit 1fb3a7a75e2e ("igb: Fix an issue that PME is not enabled during
runtime suspend") only skipped pci_save_state() in __igb_shutdown() for
runtime suspend, leaving system suspend still saving state and changing
the power state.

It was commit dabb8338be53 ("igb: Fix WARN_ONCE on runtime suspend") that
removed pci_save_state() and power-state transitions from both suspend
paths, making pci_set_power_state() and pci_restore_state() redundant in
the shared __igb_resume() path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/dc5ca30e9700d3758a1=
41b5d1434d7cf5efdf5da.1798877416.git.lukas@wunner.de?part=3D1
