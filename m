Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98018606A332
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 13:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Nvlha/WU;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=DUj9FY4E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 745AC8117F;
	Fri, 18 Dec 2026 13:16:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8sscX4yQHZel; Fri, 18 Dec 2026 13:16:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D8118226A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797599762;
	b=BZoiHwAiwlYyZDXIO7QK4rX4o8MX+ImQmto3KyaouXvDTa2NG14AA43OfghmBpAUDSHA
	 S8heTcOgKutj6OTxvf2NUd/RI9SAjV0m6PW0+6gu0/mK9uyOX+NbLquMhLZxM1cCiYFzg
	 AMgm13snCl0aF4CYJvOwjr7lpP62AKjaOxZVhbcEJ6froGOkcQvv15AAvlk7MrXCx8Kp8
	 n5qRpjrAEdgRXuuZ9wAyj4MLrsrD+WvsvfGza/NISPssP1V8zuzimNwwRHAsV52V2YeyX
	 WawB5JIjRL6o4ds8k7zgO0zDsQNt7SYMlj8/tiBrRgOBRIV4kpRgSBWMuZ5JshyF/QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797599762;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Zoyky+Pow5hFpvXHO/kmoXjItBGdFNQDRU3FIyCcd2k=;
	b=BHDwjG1gSx8D+vob0BummMJuwO2en7DCLTHVGvFzNrEjaYiWVgVepyaw5FeBPfnGoZ5K
	 XlreEuGvgQ9DzX4MnRTN9tHvARpweVoBhgYDLRhko1DAEM1BJwDhK58244oUY41SaV4zt
	 3bGVXpPogkmBuDDbAYhmTt/j139F3xt0WTg/3iCzvWjoW8M3N/IlqfhC7BNC+PMA8+MgA
	 RDIq3Mu89CJ0g0byDOGcYHvedoCPtNZebp+yg21fSAa5oAAMYK2aiHAhIZxoxdEdKk7ye
	 ykguuUnUV9jM4lAucBsIplEQKpjBBPYOdGoCNCJ0pybuw5dEd15czolJj3+BuCG4nYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797599762;
	bh=Zoyky+Pow5hFpvXHO/kmoXjItBGdFNQDRU3FIyCcd2k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nvlha/WUl9I8Nol0LzVkg6dMrFub8WPIQ/w1iY9Tv6eIv+V7I4gOvuGczw6KIs4Bn
	 TTPkkU7ZpvY4ITqtSMwXVBbZk77EGjDO3jxHOqsAhRVhP2d2tVphqrbWrSSPii+Dc7
	 yc1kSPkBemDG9oOtVnDF2gdlHv4lJONs01K0jQ6Cia7ZKYYctrX45m1kZKJsxT+vse
	 85z0OEy+ktbkTGwWihWSH3N/wc1xw8u1EUzz3TmXbfQh1KjhOpWLZ95CQPHui1WrrA
	 OThOIaTXV5lOpCaAsy8lcgd2fONNu4kFbcEwFk29CK5nE22WWvCoaGafiWRFD/ThlM
	 IF6/0c27wJI6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D8118226A;
	Fri, 18 Dec 2026 13:16:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34AC8475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:16:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2635C606F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1cd5JJg_OnmD for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 13:15:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D4B3606C6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=aaron.ma@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=DUj9FY4E
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D4B3606C6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:15:57 +0000 (UTC)
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 992EB3FC5E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797599754;
 bh=Zoyky+Pow5hFpvXHO/kmoXjItBGdFNQDRU3FIyCcd2k=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=DUj9FY4EFUoCkdu1pymqkEAMfwEN3yN8qZAUiFXaEb0A6SS1jrmvhqJhcpOe2Bfx7
 fpBjFtKL38j2YEZ7XYyk3p6lESSilKrf7TBjpP9jjRmUcbQj4+fqp99jODwpeUHoFQ
 MRNrzth+n1PS//T80wi/TgHiNShex01Dis4MIWqPpqnHWk29T5tVaVeZCDtpxGxEE8
 AUZIiMUy2qc4cp7U6eJWENEu1LIz6WiPjzjYhWlR98NuesSQvI1FEzrjorQ+nk4yPo
 WPYpL9rSaPv9GSlsH6FW/Ly/Jur3YefXzzYfX30vmyFEfU0/pWT89zOWaizGoyaHwD
 m7E+/OE4ve3rMKuzmefZ31alwEfIlMITreBSQewiqgdwUHwPJ3rL3gDi6r17MTXA2J
 D6EQDe/mX/PFX35X06aAQulVIAqEtXi4T71VAkM9lDhkIGFDNpHGZcJ4n0j+iCRMnm
 VAMjEBg62Qxc+OOtf43YKm6jat8EE02EzdaUgr2fSP4yM17SJR4bScb3qS5a+/pu2D
 zet7uCygiGXgppjOJEwVjjDYQZ+Nu6pYvkTzSDOCbr/ykVy8/e348n5+vRG0w9RilD
 HGn0czPLQzjGoD8UH35okySjyRfeqBpXMbZwklIbz7W0hVrnRdgK70hkJsmC4/A9l3
 eNYXAEBAA9C4cXtE75o7Hyxk=
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d6036854so5373304c88.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 05:15:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599753; x=1798204553;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Zoyky+Pow5hFpvXHO/kmoXjItBGdFNQDRU3FIyCcd2k=;
 b=kWUjFIGx/T0+N3Q72npkcgoFKsY8+ogYq1zpnpsC/W3o3TzWghaGCQJD0AuPMM4yoN
 dVK8p6HANxJC9qaXKfn3+Lj1f2vExMZPYJjI0FKseOqRjmODvAgvvZEPOayP/nXah3B9
 1yZnQtEcfd+qY6tqLGsL0NpBm/3i/QsRroOdpoAhBGnN7G8dTPfDtVZU0wTAzupNXhdT
 RN5qS0KlktdK/RBBNHvYWPg2itWOKCo9tvVa19soydAURH/ubDN1+yUpUlIIzHe67+nR
 97tEDTCex+m3OX+SkaYJVB1e206tIMH28a2FxkS/o1sbwV7T3s8sh+IF62clFLopUxlr
 ppJg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+oa0gPYCfYRKco9Z+Ds+fm8XpqWQICV0O3Og4r7dNFCDMMdE5x5UIzqSRuZiqYt0YWazg5E8py3zAwssJ0uw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFHK62nLMPY1+CeKLYhFhBM5ycC5qLZv+wQxyf73G89aL+lOJkD
 T2P0EyHaB811Sp7UUhJYGrRmVs4FYdXfya7npFPOUIAa1hEDAuAqS3GLN13wd2VXJNbza6zw/eW
 wlwoApI6R43IUmJ6YPwmdI2a695k9Z0rmCWiV7t03DNzD+qROhOY7b3XtmyxRKLCGRMCZj3lkpc
 zNtckw5JBFtn7jfIgS1Nkn3jV2UkavsGLfKHZAUvCMmfLxz6N0cdSyIA3jsYqzxQ==
X-Gm-Gg: AZFdTZf2O6GRQy8Jk1Uo+NthsYRj5RErwlInnssUC8HEvB1WEiDcin5YrIsZpJT69jR
 zC7OSrFV+fQg7s6wOVeUYZjywPc/kvmcprpvSvJAG7O7oWfK7w0TgivA+gFECoMVHVHPQdRX2ee
 lnSYe8sZ1jKzWxvmwPkESEfJtWwg6o4RD2N7sOuMQnjFW9tLduQKv4jTnU/cuDsSpM87YrCoJKD
 I36UlyIy6Cnq/6We+woYd8tWpDVIT+7JBlFcIQ8aUug19lBA2krewVdCm7FSUpxPjbQaQVSEV9I
 zp9rlm8x65pFbjWgI4LCCgXt8UhMWMI/AO9wu/Fy9k8p3CUvpxzDpAq3cBGjZg8RxZJzUfBIm8l
 MltVG
X-Received: by 2002:a05:701a:6950:20b0:18c:e014:6f1d with SMTP id
 a92af1059eb24-1bc05ab9044mr5214449c88.1.1797599752750; 
 Fri, 18 Dec 2026 05:15:52 -0800 (PST)
X-Received: by 2002:a05:701a:6950:20b0:18c:e014:6f1d with SMTP id
 a92af1059eb24-1bc05ab9044mr5214421c88.1.1797599752184; Fri, 18 Dec 2026
 05:15:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-2-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:15:40 +0800
X-Gm-Features: Aa3M54pW8DjOAfdMFv9TKgtM3R6RV44YnAviHsFoxRFz1nro_cFu9aTFlh6nnzI
Message-ID: <CAJ6xRxWi7qf5v6dH5L0owbSPS5OE1aPzo-EW8N+=zw+6cKm_rg@mail.gmail.com>
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Henry Tieman <henry.w.tieman@intel.com>, 
 Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>, 
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>, 
 Preethi Banala <preethi.banala@intel.com>, Kiran Patil <kiran.patil@intel.com>,
 Dan Nowlin <dan.nowlin@intel.com>,
 Stephen Hemminger <stephen@networkplumber.org>, 
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>, 
 Ivan Vecera <ivecera@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: multipart/alternative; boundary="000000000000ad74a80662e84e0c"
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ad74a80662e84e0c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Petr Oros <poros@redhat.com> wrote:

> A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
> ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
> port is gone from both the boost TCAM and the driver table. The
> udp_tunnel_nic core is never told about it and still considers the ports
> programmed, so the Rx tunnel offloads silently stop working after the
> reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
> inner headers are spread over all six Rx queues of the test port by
> RSS, after a CORER they all land in a single queue, the same as without
> the port. Removing the port later trips the WARN_ON() in
> ice_destroy_tunnel() because its table entry is no longer valid:
>
>   WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280
> [ice]
>   ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
>   ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 typ=
e
> vxlan: -5
>
> Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
> programs the ports again. A PF reset keeps the package and the table, so
> it is left alone, and so is a PF that fell back to Safe Mode because the
> package reload failed.
>
> Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
> udp_tunnel_nic state of the netdev from being freed by a concurrent
> unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
> remove rtnl_lock dependency") need it for the port table as well.
> The netdev is looked up only once RTNL is held, because it can be
> unregistered and released while the rebuild waits for the lock.
>
> i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
> port offloads after reset").
>
> Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v3:
> - take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
>   udp_tunnel_nic state against a concurrent unregistration of the
>   netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
>   rtnl_lock dependency") require it
> - look the netdev up only once RTNL is held, it can be unregistered
>   and released while the rebuild waits for the lock
> - skip the replay when the PF is in Safe Mode
> - commit message updated to match
> - dropped the Tested-by and Reviewed-by tags because the code changed
>
> v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com=
/
> v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com=
/
> ---
>  drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c
> b/drivers/net/ethernet/intel/ice/ice_main.c
> index 9644b25e793557..536251abb84e05 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum
> ice_reset_req reset_type)
>         if (vsi && vsi->netdev)
>                 netif_device_attach(vsi->netdev);
>
> +       if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)=
) {
> +               struct net_device *netdev;
> +
> +               /* The netdev can be unregistered while this waits for
> RTNL,
> +                * so look it up only once the lock is held.
> +                */
> +               rtnl_lock();
> +               netdev =3D vsi->netdev;
> +               if (netdev)
> +                       udp_tunnel_nic_reset_ntf(netdev);
> +               rtnl_unlock();
> +       }
> +
>

Hi Petr,

your patch and mine overlap =E2=80=94 Przemek suggested we agree on one cal=
l
site for all reset types.
May I ask to carry the replay in my series:
my v4 in that thread reworks the same spot in ice_rebuild(), and
the rework needs it =E2=80=94 the replay has to run right after the package
section, before the PF VSI rebuild.
I will split it into a new patch in v5.

https://lore.kernel.org/all/20261208080908.109246-1-aaron.ma@canonical.com/

Thanks,
Aaron


>         ice_update_pf_netdev_link(pf);
>
>         /* tell the firmware we are up */
> --
> 2.56.1
>
>

--000000000000ad74a80662e84e0c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 9, =
2026 at 10:32=E2=80=AFPM Petr Oros &lt;<a href=3D"mailto:poros@redhat.com">=
poros@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">A CORER, GLOBR or EMPR reloads the DDP package in ice_rebui=
ld() and<br>
ice_init_pkg_hints() clears hw-&gt;tnl, so every offloaded VXLAN and GENEVE=
<br>
port is gone from both the boost TCAM and the driver table. The<br>
udp_tunnel_nic core is never told about it and still considers the ports<br=
>
programmed, so the Rx tunnel offloads silently stop working after the<br>
reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the<br>
inner headers are spread over all six Rx queues of the test port by<br>
RSS, after a CORER they all land in a single queue, the same as without<br>
the port. Removing the port later trips the WARN_ON() in<br>
ice_destroy_tunnel() because its table entry is no longer valid:<br>
<br>
=C2=A0 WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280=
 [ice]<br>
=C2=A0 ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5<br>
=C2=A0 ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 =
type vxlan: -5<br>
<br>
Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core<br=
>
programs the ports again. A PF reset keeps the package and the table, so<br=
>
it is left alone, and so is a PF that fell back to Safe Mode because the<br=
>
package reload failed.<br>
<br>
Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the<br>
udp_tunnel_nic state of the netdev from being freed by a concurrent<br>
unregistration, and kernels before commit 1ead7501094c (&quot;udp_tunnel:<b=
r>
remove rtnl_lock dependency&quot;) need it for the port table as well.<br>
The netdev is looked up only once RTNL is held, because it can be<br>
unregistered and released while the rebuild waits for the lock.<br>
<br>
i40e fixed the same problem in commit 1f190d936948 (&quot;i40e: Reprogram<b=
r>
port offloads after reset&quot;).<br>
<br>
Fixes: a4e82a81f573 (&quot;ice: Add support for tunnel offloads&quot;)<br>
Signed-off-by: Petr Oros &lt;<a href=3D"mailto:poros@redhat.com" target=3D"=
_blank">poros@redhat.com</a>&gt;<br>
---<br>
v3:<br>
- take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the<br>
=C2=A0 udp_tunnel_nic state against a concurrent unregistration of the<br>
=C2=A0 netdev, and kernels before commit 1ead7501094c (&quot;udp_tunnel: re=
move<br>
=C2=A0 rtnl_lock dependency&quot;) require it<br>
- look the netdev up only once RTNL is held, it can be unregistered<br>
=C2=A0 and released while the rebuild waits for the lock<br>
- skip the replay when the PF is in Safe Mode<br>
- commit message updated to match<br>
- dropped the Tested-by and Reviewed-by tags because the code changed<br>
<br>
v2: <a href=3D"https://lore.kernel.org/all/20261207102028.1027184-2-poros@r=
edhat.com/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org/al=
l/20261207102028.1027184-2-poros@redhat.com/</a><br>
v1: <a href=3D"https://lore.kernel.org/all/20261002130752.2597259-2-poros@r=
edhat.com/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org/al=
l/20261002130752.2597259-2-poros@redhat.com/</a><br>
---<br>
=C2=A0drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++<br>
=C2=A01 file changed, 13 insertions(+)<br>
<br>
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethern=
et/intel/ice/ice_main.c<br>
index 9644b25e793557..536251abb84e05 100644<br>
--- a/drivers/net/ethernet/intel/ice/ice_main.c<br>
+++ b/drivers/net/ethernet/intel/ice/ice_main.c<br>
@@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_=
reset_req reset_type)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (vsi &amp;&amp; vsi-&gt;netdev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 netif_device_attach=
(vsi-&gt;netdev);<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (vsi &amp;&amp; reset_type !=3D ICE_RESET_PF=
R &amp;&amp; !ice_is_safe_mode(pf)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct net_device *=
netdev;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* The netdev can b=
e unregistered while this waits for RTNL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * so look it up on=
ly once the lock is held.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rtnl_lock();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0netdev =3D vsi-&gt;=
netdev;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (netdev)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0udp_tunnel_nic_reset_ntf(netdev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rtnl_unlock();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br></blockquote><div><br></div><div>Hi Petr,<br><br>your patch and mine o=
verlap =E2=80=94 Przemek suggested we agree on one call<br>site for all res=
et types.</div><div>May I ask to carry the replay in my series:<br>my v4 in=
 that thread reworks the same spot in ice_rebuild(), and<br>the rework need=
s it =E2=80=94 the replay has to run right after the package<br>section, be=
fore the PF VSI rebuild.</div><div>I will split it into a new patch in v5.<=
/div><div><br></div><div><a href=3D"https://lore.kernel.org/all/20261208080=
908.109246-1-aaron.ma@canonical.com/">https://lore.kernel.org/all/202612080=
80908.109246-1-aaron.ma@canonical.com/</a></div><div><br>Thanks,<br>Aaron</=
div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ice_update_pf_netdev_link(pf);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* tell the firmware we are up */<br>
-- <br>
2.56.1<br>
<br>
</blockquote></div></div>

--000000000000ad74a80662e84e0c--
