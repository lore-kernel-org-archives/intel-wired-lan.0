Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A74606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 13:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5Ppro9Wm;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GFWMHgkh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94E7B81E51;
	Fri, 18 Dec 2026 13:31:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ttlooeO1TAHJ; Fri, 18 Dec 2026 13:31:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D298C81E56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600714;
	b=Gnzk+XFGkwOxObgcks2LQ9ak0aY0+/UXlV1fYxs6pbwhbQqcnn1hP5EwfMfD8tv4Jf2T
	 5xQIJe0Wi4yYWA5w+bDHE7y6zMGUdPAhGRQulY4R8KCLo1mevW7ekPADSYbrBwN0qu8nr
	 msexWQW4TiZWW1NHfhUcCis4JEuqMBfeyU2HySk+PA4CF1zCQ6swflUmWr+e5rEDwkcjh
	 OaFmqbTH2ytrPcJTs/lA6ZdzbX56moBObOXi9pbiRWnxFdPn+4YyrOj71VupmmxFVYFod
	 xqaLQLFVn9BjIoWhjmXRuHmEIY4wIc6N7hsRMSbpJGrlCPlb7SWzhI0CaBrWZl7hD1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
	b=GAS7i45MSNbYUgbvvLHsZ1ZCnCfEB3QXSfS8fVZlLeAZLGQF7KgD7p85t4GqWt1xi7+C
	 8bCsCi7puEurf26WQrWKG7rI+DL6guyrwyf0XhMG0O3tt2lHrkVM12R1fumF2PXBcXUA5
	 f3C/Vig9QDVPNkpf/Da3XGQJBgKIeO6AW8KWqlozXxS2rnrgAOzs3OU/TEM5dtk1LlsdP
	 QOeu8qp21Mt97vHfAGDie17+ZUoKCloW/k+aI3OhMsTi3m9LcJiTAODc6VZSkjQidCA0r
	 gpS7PNa0jJGjFOa80kTrv7+YzEdiIewxSnG3rz4O3A2/hU+yxFVGzOeawtv1rhHXgoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797600714;
	bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5Ppro9Wm/AjqQgRlW2dS2mKU+F4uemUXz2R007MA/NrAwjwAQnJmCHoAqs3BP5BLj
	 qmYeK1sY5dQ+GU4oaosMN+aZAVIU5mSCh6DmwhCBmnE4nLp77UvOTS6g8seqjHTm6X
	 ztjKE6LWlb8EjnRrrdKyYI3366tZJl+0EtouYH/P/Ph7DU74+HWlxphbA8eWEb1TvN
	 aWm1cXBYJ8Zatg0J50k1utg1LYjYmnCqPYc3Rx3S6HMuBDKo/TT00KsdMK/UNSMo3e
	 1un7Bd+/cbNPVXf3D37uG+gk7+8/a6IU91IODL9JXlKygwtiemTah9NQSSCHWRKbQ2
	 iwGLK2knL1/uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D298C81E56;
	Fri, 18 Dec 2026 13:31:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E6C66F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:31:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D8C846071C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LRM2BNhdYJpv for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 13:31:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A88E606C6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=aaron.ma@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=GFWMHgkh
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4A88E606C6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:31:50 +0000 (UTC)
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A9FBC3F830
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797600708;
 bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=GFWMHgkhQyL+XZfhPDKSvH53ybpc8V8kntMfeSsugEW0ljWh/OVWkkqxy6FKQeL9Z
 5cDvq+fTcQhobTTyexmsNTZNvm3jO5GZzToxpZ0MIa2Vnh6/IFEtfBDRb7S1dyUBKx
 QY3L9xJ9HG4+LjnxkWpX41TIv5uhHkGlwCeGqMaNiEecJfe7bNm1JBMUkaw4+JYvzD
 1NYuTcFa9ZMEqM+e0GNQbr94GIF5YCXhbSVz2AxhbWYtUbjUyYk4cBy+qTfFWeZD/g
 scEw1jYKsO+mkcSY56yyJystJ5DcxW4OOVeXKITS+dr4ijmuD0LCIiQ0jH2hOh3SBi
 gIf0Pa3zkDIBB4g4Y+XGzl4QrmIOw31/jDyYSiPjjlGik2C9HLdHFsQ7EpcclpZ6Zi
 t7dn/Z5J01s6HxiqJXypgoxoJZppPxpGOK8vdff4uj/MYCTZugxO5bZH/Km3MM8uFF
 as3Ooi16JsKPBv8rwzKweW0Yiwz1ZM5W/Dvzzjk2vTOQe6t76wyH+2S+bPrZLtpgFB
 TWQvAnaeR5ACYE6XvSfG+BM7Usbd9JCf7B6nHx0x5Ztj9lpMmQACXfbvDQdSG6Xl3F
 cNdr5B6mOJCLTjK7kzwKi9P7gYKQXw+Yhk4nVXzjS/HEMVUF5PydixE9xff36OlPfx
 BEwCoDRUSBslsrJ1UL2nxVTU=
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso1749480c88.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 05:31:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797600707; x=1798205507;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
 b=w462qk7uWNdbNcVU7+TJ+XoJhC6kwjD+yy9Z+UPTVP1ZcM4QnAV9y7GgWMag43E2X2
 RaK+fNf9e+M+KqRRKoAOEwp8HKxWNOp5ZwO2BNRqzr47200U3NCVGpZ0P/585WBhIE7S
 yMKLyfLuopC9/bj8XS/go613xQUapjOaFnK+jH7K8PYIiRR0g8L8G7jNTfbX8b9Akod5
 Vvov4dswRAgRM2OGJ9J+2jm5IUwfjjdxdarkDaHFs/zIqVMv59dGgfnYhLecAtp1RI/4
 3R/+T1y81Du28iKjS3vgJhOK+zjDcBBFjgPVyOerc8E2l6wC2UhGbZT8DGCFbr+310Em
 WThQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHvfk4aKAUbjPRAhv2Z+AnL3WQvuxoiTjrjgdBHMArKIF8oJBBklitnDTGMskx3JesPuZX7y+rjUMYlOS6IKak=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHRuhLEI3DXCQWj5Dxb76/NxrOad7w2Tw2wm9cxDCHnp15s32y6
 4NQJssdb51Qk+PIEe30Od3hG2q+ujph0+NciQJGHFvL9FGt9iwVVYQHjW3B2IorlF0Oja8nvERJ
 Z32I5x4+k0LH7quDt1DoG/+3yXOg2Ei4k8RwuuFby/9VDXKUsiUFIeAOlUd8oY/BKh51n3oCmkE
 q8+YRBbl1/+sOOGUxNunqSA36dzOyk3OY562F21dw9VfrAGW7U2ndlsPqNkCknYQ==
X-Gm-Gg: AZFdTZdg5A2wcFbjgcmtnDyiXMigQVwHc0m8iw2AB7rC3RjROuiy8Iw+CrRObXHPjHB
 b23nDn+EdetiFK0kQzRa9bR5jeM43L2BMgXLEwas4JB3Uh5Wf2nNEXBw91hjl8gE9JUuPoKChog
 TTOFrzBkubD2W3hC+eqEwU6fVG9pD7B2ABb7FemB1+m74/y2+Ehy5KJUmt9mGG3q/9UmCLDLl5S
 RZ1zZO29dL/TkBpVuV9Wpx4V5/2ka/sb+ZpEVW+Q/a6Yyb8cWYy7z/4M+jXiRnv2sHSovW1Tyej
 MjmhV/HMsmnWkxRjxrIxjFf93GgQODle2BaDTvEkwIlBe/2BCEIiuIxatANxG/LD4MCR23oTEKZ
 2kJBK
X-Received: by 2002:a05:701b:5b:10b0:1bb:cd1b:ced with SMTP id
 a92af1059eb24-1bc0788eed0mr5499721c88.11.1797600707038; 
 Fri, 18 Dec 2026 05:31:47 -0800 (PST)
X-Received: by 2002:a05:701b:5b:10b0:1bb:cd1b:ced with SMTP id
 a92af1059eb24-1bc0788eed0mr5499704c88.11.1797600706559; Fri, 18 Dec 2026
 05:31:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208080908.109246-1-aaron.ma@canonical.com>
 <003f6452-e9c9-4a76-880c-a4e1fea5425a@intel.com>
In-Reply-To: <003f6452-e9c9-4a76-880c-a4e1fea5425a@intel.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:31:34 +0800
X-Gm-Features: Aa3M54oxI-sqrir633hWOmPwURFT7SHv2SJYFTGBc6s7caZfEK5q3N8X8mkLha0
Message-ID: <CAJ6xRxVdV6NX+BM=sgs_dZ27mQkFB7Jo5NAcJju9AbwBLGE-Zg@mail.gmail.com>
Subject: Re: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, netdev@vger.kernel.org, 
 Petr Oros <poros@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Jakub Kicinski <kuba@kernel.org>, Qi Zhang <qi.z.zhang@intel.com>, 
 Beilei Xing <beilei.xing@intel.com>, Yahui Cao <yahui.cao@intel.com>, 
 Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
 Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:33=E2=80=AFPM Przemek Kitszel
<przemyslaw.kitszel@intel.com> wrote:
>
> On 12/8/26 9:09 AM, Aaron Ma wrote:
> > During system suspend and resume, affected adapters can lose firmware
> > DDP, Double VLAN Mode (DVM) recipe, and offloaded UDP tunnel state. On
>
> expanding a bit my last comment, after additional tests and twiddling
> and cross-checking with Petr's stuff in flight.
> perhaps it would be worth re-posting your series with Petr's fix, and
> one from me (feel free to cherry-pick both), one PR that is overall
> sashiko clear and fixes (as the main purpose) real bugs found outside
> of intel is most likely to get merged this year ;)
>
> I have read back the boost TCAM before and after a PFR on E810-CQDA1,
> E810-CQDA2T, E810-XXV (your card), E810-C and E830. On all of them:
> - a PFR wipes the VXLAN/GENEVE entries of the resetting PF, and nothing
>    programs them again (an upstream bug, not only on resume);
> - the DVM entries, the DVM recipes and the package survive a PFR.
>
> So the package is most likely lost at suspend, not by the PFR:
> ice_prepare_for_shutdown() shuts the control queues down with the
> "driver unloading" flag, as rmmod does, and FW drops the package once
> all PFs did that. The PFR on resume does not download it again.
> Please describe it like that in the commit message.
>
> For v5:
> 1. Keep the package reload on PFR.
>
> 2. Drop ice_dvm_update_dflt_recipes(), unless you have a readback that
>     shows the recipes lost while the package stayed loaded.
>
> 3. Keep udp_tunnel_nic_reset_ntf(), for every PFR, as a separate patch
>     with Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads").
>     Petr's "ice: replay UDP tunnel ports after a core or global reset"
>     skips the PFR on the wrong assumption that a PFR keeps the table;
>     would be best to agree with him on one call site for all reset types.
> https://lore.kernel.org/netdev/20261209143152.1367868-2-poros@redhat.com
>
> 4. Split out the service task part. Stop the task at the beginning of
>     ice_unload() and in ice_deinit(); ice_remove() is covered by Petr's
>     "ice: stop the service task before the PF is unloaded".
>
> 5. Then drop the reg_state checks and the rtnl_lock() calls, they are
>     not needed. rtnl under adapter->rebuild_lock also deadlocks with
>     ice_dcbnl_devreset() on another PF, which waits for its reset under
>     rtnl (until my "ice: don't wait out a reset in ice_dcbnl_devreset()",
>     now in Tony's dev-queue, lands).
> https://lore.kernel.org/netdev/20261102105346.30739-2-przemyslaw.kitszel@=
intel.com
>
> 6. Keep the PFR quiet when the package stayed loaded (no "already
>     present" message on every PFR).
>
> 7. One Fixes: tag per patch.
>

The patches will be split into four: package reload (1/4), tunnel replay (2=
/4),
service task stop (3/4), Flow Director (4/4).

I've written to Petr on his thread, asked if I can carry it in my
series to complete the rework.

Thanks,
Aaron
