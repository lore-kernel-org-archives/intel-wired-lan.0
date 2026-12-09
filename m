Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A56E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 08:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hKd107/F;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QZE3iRzd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 629014058C;
	Wed,  9 Dec 2026 08:18:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Qn688tqR_4b; Wed,  9 Dec 2026 08:18:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5EE8D40599
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796804294;
	b=ik51m9E+LyOmlQzE2XAcIs91d7SPwwVxhZ2bt9vWVPj6XKBf2OrU+NAEpWfOOvw9OkV7
	 DMfF81sO+Z/dhw8MJsHhS6DdGfjZ02kZ/ZcoDwbErBiiD/Du2paGNBeA3E2wVM/YVT3mC
	 LN5RwlTkoiNuQjFv69eaOzsvUwboOL8bG/RaQBwHfNWAlR9fyc5ZghRysI6XatRp+ETyz
	 UOOxoNs4FDzOYiZUk0obDoyM3alTQZgzmi3btZ4ygVUCi+fScd8KVE9lUAEd54jvrjzqy
	 hIOqno5gzIp1ote8a7UMZqxyn4ATscB+TpveYYvrk2Ain+Rf1AnfOiRGg884N0FSl7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796804294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
	b=UruVq6yn1lZbGNTvQUjjNRN830E4QPJ+C2NPk6bbYorbDueu98/IjZpFPYc7J0QbyVx4
	 /JparIcsCWTyozvYZhgpXtQr7WLB6JK/RUtSpsNg1PRN3BhxTdMPBs/jIJXrMHR50trgS
	 P4Eu8Zf9Vf+3jgKn29R+Ivxduny6LvOeTOPCZQoQBfsMxBvSIfmJASoyAPCGHQKvM7mib
	 Z8qrJuQSzxzoAGA+9YvjC+NMGjZS7k4Il/2Pt/uCishMVzit10R0M793HAapisNEiQema
	 tsKE/59zOtltCBMm0MKlr8SQj0PXT3AnuSBb5svzWcd0tpzNBZ4v4v+EHtdLL2LrE5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796804294;
	bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hKd107/FajtMH2l1QxAwkX1oLPNSWoJ6KuEvvOLzIYpta/4C1YBAXkD0Bf9CrV7id
	 EtHcm27GkpYtAFFS6X9yAET2nwt9+afmIjmXR3broafkQp0vmkRi5w4mnTqHVyEp1U
	 l0z7n3urnOBynyn8qHcM2kxuJObjHY7DpHV3WlJgqjn/GlX5VHBHUrWGksBUhDou2r
	 AwfkRE77XZw4SKPVmGzX+nt5rZJLIy3CRX1duzI8z9rB1P3b+iSmplIbpY/xBYRbVC
	 aui1JTlmZpHOLlKnlwvlJzP9JTi2bz8HDRrGSc7OB760yrrSjpf/u7of100MwA3EE7
	 Pcf6ZXSgZ4IVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5EE8D40599;
	Wed,  9 Dec 2026 08:18:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F0B719E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:18:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D6D11608A3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ClqMYfkQSpfH for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 08:18:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D37F607DC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=QZE3iRzd
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4D37F607DC
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:18:10 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B87F23F857
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796804287;
 bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=QZE3iRzdPB3K8DI6KMSsT/nuviPMu8CMhqN17HrGvQKhPTZ4gvdJy8z+2qNJA8RIT
 QXYCgzDBzHwuKq4gRSxvIgdzx199R6SX/rR4Ol2pgyZRtNmvIe8UaK83EELzkWhHyp
 967ZU1vZDNyZ2FGEIySfgO4zXrnVj+kyHdwuUvp6xXgRcdilXbziu67AJUoX+OXIK/
 XjtVUqk6IaN/13Q+tNaE38bECEYwnoBsyee6jFqUxECPm3Mp40Ll4ezXKLFvPqB/rB
 5fe1febxPc72myoXrbPutHMGuxtFq7EOtu8wqFmVHpJ/wDtut8LEZJT24C43YwMHvM
 ODccWGMmCqrd4hU/jHABEIu3el7skbKsjV/FWaPxuiXbI3g6e3LNYCgm9qSiWkcIlW
 jR1omEk1NQu5gi0FBr2TgtGiKt4tkPAB5DD2mlmXZV4eIXTrB2PAkiWBgpdosHJUC1
 6vj88h8A7fP9dkieOqQjbdM0lxiD5fISHGVt7TOMWgD4szqkLzJiomQtAaqR5Jjguf
 +zyI4aZ4kt326tfSrU7mze5lMpXLNdFSbNJbjRcQNtSopnWRI3MczPcB2Tb9xt1cBV
 BINUcHt1SgWwvCSXIUzmuEGG2qnkSinsm8SdeJmaHWXjnuZ/uWOdiIoHNm+zVahin7
 DO4WgGOld9H4qPYdgauj7N2E=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b5d0ec6c25so139836a91.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 00:18:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796804286; x=1797409086;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
 b=OS6DIfBH9iaz6rsd4Z9sQGPYZ8w+UCcg8OVkdohq8cv0BhgnEZoaXvmwC2U50E75Te
 /3ycdJWRGzgpEyfsITZRZ+OclE0e2c2SL0Hledm+gnAKJXYTiUpEXR57LXjpE8PuIke9
 PsPzigIsCDItApaUFza5CMTYRp+x1NCvcQebnYQGOeaC2YU+jh/S4WUI8u/9MtxH/VE9
 AO7Iw7YOYF+j4/EAGUBrqx+g2Zqu+H1ny6jqAxwWg4WuKj3Je/evXSAfO6ZcqZ66NH15
 mAfuMLCDj7ggZhIgUP4nfiXBidjBk2w/r1zcdDL7VqUqA0BhEegaD2Pam9LuyLXq2GBx
 tyoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFDAqgFI5I5lqqsrIM7EKesWyhenkg4N+m+0xWIenZ7a3uaZ/m8Qs2I9eOrhz2kkk/jky4o4FquAsUiReP5quA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG/GEf04HRsmrXgCZFAO/Jspm2Pfm2nRLaDkTDuS2ZRBFinvO0s
 HSGUeJbM8s7/hrXqsVXEj5HZyMRtrlldUpeo0QFR7846qqVjHMA1m/pIe/qKFxPC5OCYnH2dXZY
 J5xMYOgm1sdswcwqwQLqGmHXEIg7wuLf77uooibXKtwZqubUbufbgjiC6qmaWYfkxuJ3HpI62n4
 aZMWlIF44yEr8=
X-Gm-Gg: AZFdTZfO1QI4qqPsl3GNruw7566H6DKtnuRbErfk5KCcWQ6kImNqw2GyeZA4spm3MBx
 8m4OFb7wj1MhJgb70VXZfv3ZJy/p72gytGDOtjWNH7lG1cL9ZIibNLVlpulvXlweRwkzYz9yXDd
 RWduWJq9UF9AxY9wDXz9e2xIhGUZcjeTl3eRluXViUDZFLNV85U2sjJzhMf18mZ21qyXqBqP+v1
 VbomG/ZLiBOfK8wiHytqvZPxwIWKrP9DAa2hG0oDx4RTg7ZmQBWtPtISZw5p+AC+7aRQuZvmFPT
 zRY7dYL5O9UZwdWo0UUCVnHMERKqAyALrF/YGDcX+HUCY/FTAEvzHAgZPzAttOqcPy0od3wCmc6
 mTStS+s2nk8fhHfw7Vrq/OsrqaOw92so1tiZaGUzm9MSleWWCzuk6QPJu8N3L/Mtbap5HJ2uz63
 mkBbRugApH1Vutvu1yU9LE4PzQgpmXvGzj47Fy2bo/mGQ7wnxW0eitvytbi5EHuoFb+cmbCLgb9
 K1xdwNqzcJEQCe1PoN5cJHWIyRCiIv1bBJZbEM40Tbj91oRlZE3k+nenwcpewN2TV0pIslbBIA=
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id
 98e67ed59e1d1-3b87f8e4a55mr1236704a91.1.1796804286247; 
 Wed, 09 Dec 2026 00:18:06 -0800 (PST)
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id
 98e67ed59e1d1-3b87f8e4a55mr1236680a91.1.1796804285952; 
 Wed, 09 Dec 2026 00:18:05 -0800 (PST)
Received: from localhost
 (2001-b011-2008-63d2-a828-5e5d-46ef-345b.dynamic-ip6.hinet.net.
 [2001:b011:2008:63d2:a828:5e5d:46ef:345b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b87167ffc9sm1136614a91.1.2026.12.09.00.18.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:18:05 -0800 (PST)
Date: Wed, 9 Dec 2026 16:18:03 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: pmenzel@molgen.mpg.de, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
Message-ID: <axkOu5fb0pSnve7K@an-XPS-15-9520>
References: <20261209011831.445883-1-an.wu@canonical.com>
 <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:50:32AM +0200, Ruinskiy, Dima wrote:
> On 09/12/2026 3:18, ChunAn Wu wrote:
> > On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
> > 0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
> > an IPv4 address by DHCP when the cable is plugged in after the system
> > has booted. With the cable connected before boot, the port works. The
> > vendor reports this on every attempt.
> 
> Nova Lake issue was traced to wrong settings and should be taken care of
> through this 2-patch series (without needing to disable K1 completely):
> https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=535519
> 
> Could you verify whether the patch series resolves the issue on your system?
> 
> Thanks!
> --Dima
Hi Dima
    I will give it a try and get back to you ASAP.
Really appreciate.

BR
    An
